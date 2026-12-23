import SmcBvs.Cor2G.CapPosterior
import SmcBvs.Cor2G.DetFacts
import SmcBvs.Cor2G.GenericProb
import SmcBvs.Cor2G.Part1.Adapters
import SmcBvs.Cor2G.Part1.Thresholds
import SmcBvs.Cor2G.Part1.Dist
import SmcBvs.Cor2G.Part1.Select
import SmcBvs.Scale.Hellinger

/-!
# Corollary 2G, Part I: the bridge from the reduced cores to the signed statements

1. **The unit-variance reduction and transfer back to `(tr, Q, P)`** for both Part I theorems, using
   `CapPosterior.lean` (`trRed`, `Qred`, `Pdred`, `candidateProjection_red`, the `*_red` transfers,
   `Pdred_preimage_le`, `postProbCap_affineY`/`_scaleY`, `postModelCap_affineY`, `mpmCap_affineY`,
   `isHPMCap_affineY`, `Jsel_red`, `betaMinAt_red`) and `Scale/Basic.lean` (`dH_affine`, `exceptional_scaleY`).
2. **(D7) for `Π^w`** (`P1SelInputs.D7`) from `hpmCap_mpmCap_of_half`, and the deterministic PIP clause of
   `cor2g_part1_select` (`cor2g_part1_pip_det`).

The per-`n` instantiation of the reduced interfaces `P1DistInputs` (`Part1/Dist.lean`) and `P1SelAt`
(`Part1/Select.lean`) is isolated as the two `Prop`s `P1DistInstantiation` and `P1SelInstantiation` (reduced units
`α = 0`, `σ = 1`); they are proved in `DistInst`/`PostResid` and `SelInst`/`SelResid`. The hypothesis structures of
`Part1/Tools.lean` (`lemBHyp_holds`, `sphereNetHyp_holds`, `corrPosDefHyp_of_cp`) are in `Part1/Adapters.lean`.

Constants: `c_H = p1_cH A c_ψ κ̄ K ϰ`, `M₀ = p1_M0 s A c_ψ κ̄ K ϰ` (no `c_w`, `mbar`, law), and
`C_sel^ϰ = p1_CselKappa s A ϰ` for `s ≥ 1` (`1` for the vacuous case `s = 0`, where `1 ≤ |S₀| ≤ s` is
impossible); `K_ε = P1Sel.Keps ε s A c_ψ κ̄ ϰ`.
-/

noncomputable section
open scoped BigOperators ENNReal Matrix
open MeasureTheory ProbabilityTheory Finset Matrix

namespace SmcBvs
namespace Cor2G
namespace P1Bridge

/-! ## 2. The instantiation interfaces (reduced units `α = 0`, `σ = 1`) -/

/-- The parameter record of Part I(i) built from the theorem's constants. -/
def mkP1Par (s : ℕ) (A L cψ κbar K vk cw : ℝ) (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ)
    (hκbar : 0 < κbar) (hK : 1 ≤ K) (hvk1 : 1 ≤ vk) (hvk2 : vk < 1 + 1 / (2 * A)) (hcw : 0 < cw) :
    P1Par :=
  ⟨s, A, L, cψ, κbar, K, vk, cw, hA, hL, hcψ, hκbar, hK, hvk1, hvk2, hcw⟩

/-- **Input of Part I(i) (proved in `PostResid`).** In reduced units, under A9″, A10, candidate A3–A6, (R1), (R2)
and the window condition on `mbar`, from some `n_In` on there is a reduced problem `X` on the data space, indexed
by the law, dimension, support and cap of the statement, that satisfies `P1DistInputs`, counts every exceptional
data set as a failure, and dominates the size-capped posterior probability of `{d_H > ε_n}` off its failure set. -/
def P1DistInstantiation : Prop :=
  ∀ (P : P1Par) (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
    (Pd : ∀ n, Measure (Data n (tr.p n))) (mbar : ℕ → ℕ),
    CandidateProjection tr Q Pd → (∀ n, tr.α n = 0) → (∀ n, tr.σ n = 1) →
    Sparsity tr P.s → Dimension tr P.A → SubGaussian tr P.L → NoNearCollinearity tr P.cψ →
    BoundedSNR tr P.κbar → SubGaussianResidual tr Q P.K → BoundedScoreVar tr Q P.vk →
    (∀ n : ℕ, (P.s : ℝ) ≤ P.cw * Real.log n → P.s ≤ mbar n ∧ (mbar n : ℝ) ≤ P.cw * Real.log n) →
    ∃ nIn : ℕ, ∀ n : ℕ, nIn ≤ n →
      ∃ (Dr : Type) (_ : MeasurableSpace Dr)
        (X : RedSetting P n (Data n (tr.p n)) Dr (Pd n) (tr.p n) (tr.S0 n) (mbar n)),
        P1DistInputs P n X ∧ (∀ D, Exceptional D → X.exc D) ∧
        ∀ (M : ℝ) (D : Data n (tr.p n)), ¬ X.exc D →
          postProbCap D (mbar n) (fun S θ v => epsN M n < dH tr n D S θ v)
            ≤ (X.post D {d | epsN M n < X.dH D d}).toReal

/-- **Input of Part I(ii) (proved in `SelResid`).** In reduced units, under the hypotheses of Part I(ii), from
some `n_In` on the per-`n` prerequisite structure `P1SelAt` exists. ((D7) is supplied in §3 below.) -/
def P1SelInstantiation : Prop :=
  ∀ (pp : SelPar) (hv : pp.Valid) (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
    (Pd : ∀ n, Measure (Data n (tr.p n))) (mbar : ℕ → ℕ),
    CandidateProjection tr Q Pd → (∀ n, tr.α n = 0) → (∀ n, tr.σ n = 1) →
    Sparsity tr pp.s → (∀ n : ℕ, 1 ≤ (tr.S0 n).card) → Dimension tr pp.A → SubGaussian tr pp.L →
    NoNearCollinearity tr pp.cψ → BoundedSNR tr pp.κbar → SubGaussianResidual tr Q pp.K →
    BoundedScoreVar tr Q pp.vk → SmallSetFloorKappa tr pp.A pp.vk pp.φ →
    (∀ n : ℕ, (pp.s : ℝ) ≤ pp.cw * Real.log n → pp.s ≤ mbar n ∧ (mbar n : ℝ) ≤ pp.cw * Real.log n) →
    ∃ nIn : ℕ, ∀ n : ℕ, nIn ≤ n →
      Nonempty (P1Sel.P1SelAt pp hv n (tr.p n) (tr.S0 n) (mbar n) (Pd n) (fun j => tr.beff n j))

/-! ## 3. (D7) and the assembly of `P1SelInputs` -/

/-- `P1SelInputs` from the per-`n` structures, with (D7) for `Π^w` proved from `hpmCap_mpmCap_of_half`. -/
def selInputsOf (pp : SelPar) (hv : pp.Valid) (tr : TruthSeq) (Pd : ∀ n, Measure (Data n (tr.p n)))
    (mbar : ℕ → ℕ) (nIn : ℕ)
    (h : ∀ n : ℕ, nIn ≤ n →
      Nonempty (P1Sel.P1SelAt pp hv n (tr.p n) (tr.S0 n) (mbar n) (Pd n) (fun j => tr.beff n j))) :
    P1Sel.P1SelInputs pp hv tr Pd mbar where
  nIn := nIn
  at_n := fun n hn => Classical.choice (h n hn)
  D7 := fun n D hD hhalf => by
    obtain ⟨h1, h2⟩ := hpmCap_mpmCap_of_half D hD (mbar n) (tr.S0 n) hhalf
    exact ⟨h2, fun T hT => h1 T hT⟩

/-! ## 4. Part I(i): transfer back to `(tr, Q, P)` -/

/-- **Corollary 2G, Part I(i)**, exact signed type of `SmcBvs.cor2g_part1_dist`, conditional on
`P1DistInstantiation`. -/
theorem cor2g_part1_dist_impl_of_inst (hInst : P1DistInstantiation)
    (sC : ℕ) (A L cψ κbar K varkappa : ℝ)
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
            ≤ ENNReal.ofReal ((n : ℝ) ^ (-(cH * M))) := by
  -- the constants do not depend on `c_w` (we read them off the record with `c_w = 1`)
  have hP1 := cor2g_part1_dist_reduced.{0, 0} (mkP1Par sC A L cψ κbar K varkappa 1 hA hL hcψ hκbar hK hvk1 hvk2
    one_pos)
  refine ⟨p1_cH A cψ κbar K varkappa, hP1.1, p1_M0 sC A cψ κbar K varkappa, hP1.2.1, ?_⟩
  intro cw hcw mbar hmbar tr Q Pd hCP hsp hdim hsg hnnc hsnr hres hsv M hM
  have hσ : ∀ n, 0 < tr.σ n := hCP.σ_pos
  obtain ⟨-, -, -, -, hred⟩ :=
    cor2g_part1_dist_reduced (mkP1Par sC A L cψ κbar K varkappa cw hA hL hcψ hκbar hK hvk1 hvk2 hcw)
  obtain ⟨n0, hn0⟩ := hred M hM
  obtain ⟨nIn, hIn⟩ := hInst (mkP1Par sC A L cψ κbar K varkappa cw hA hL hcψ hκbar hK hvk1 hvk2 hcw)
    (trRed tr) (Qred tr Q) (Pdred tr Q) mbar
    (candidateProjection_red hCP) (trRed_α tr) (fun n => trRed_σ tr n (hσ n))
    (sparsity_red hsp hσ) (dimension_red hdim) (subGaussian_red hsg) (noNearCollinearity_red hnnc)
    (boundedSNR_red hsnr hσ) (subGaussianResidual_red hres hσ) (boundedScoreVar_red hsv hσ) hmbar
  refine ⟨max 1 (max nIn n0), fun n hn => ?_⟩
  have hn1 : 1 ≤ n := le_trans (le_max_left _ _) hn
  have hnIn : nIn ≤ n := le_trans (le_trans (le_max_left _ _) (le_max_right _ _)) hn
  have hn0' : n0 ≤ n := le_trans (le_trans (le_max_right _ _) (le_max_right _ _)) hn
  have hnz : n ≠ 0 := by omega
  obtain ⟨Dr, instDr, X, hI, hexc, hpost⟩ := hIn n hnIn
  have hX := hn0 n hn0' X hI
  -- the original failure set lies in the preimage of the reduced one under `D ↦ scaleY α σ D`
  have hincl : {D : Data n (tr.p n) | Exceptional D ∨
        (n : ℝ) ^ (-(p1_cH A cψ κbar K varkappa * M)) <
          postProbCap D (mbar n) (fun S θ v => epsN M n < dH tr n D S θ v)} ⊆
      (fun (D : Data n (tr.p n)) (i : Fin n) => ((D i).1, ((D i).2 - tr.α n) / tr.σ n)) ⁻¹'
        {ω | X.exc ω ∨ (n : ℝ) ^ (-(p1_cH A cψ κbar K varkappa * M)) <
          (X.post ω {d | epsN M n < X.dH ω d}).toReal} := by
    intro D hD
    show X.exc (scaleY (tr.α n) (tr.σ n) D) ∨ (n : ℝ) ^ (-(p1_cH A cψ κbar K varkappa * M)) <
      (X.post (scaleY (tr.α n) (tr.σ n) D) {d | epsN M n < X.dH (scaleY (tr.α n) (tr.σ n) D) d}).toReal
    by_cases hx : X.exc (scaleY (tr.α n) (tr.σ n) D)
    · exact Or.inl hx
    · right
      rcases hD with hD | hD
      · exact absurd (hexc _ ((exceptional_scaleY (hσ n) (tr.α n) D).2 hD)) hx
      · have hDeq : affineY (tr.α n) (tr.σ n) (scaleY (tr.α n) (tr.σ n) D) = D :=
          affineY_scaleY (hσ n).ne' _ D
        have key := postProbCap_affineY hnz (hσ n) (tr.α n) (scaleY (tr.α n) (tr.σ n) D) (mbar n)
          (fun S θ v => epsN M n < dH tr n D S θ v)
        rw [hDeq] at key
        have hd := dH_affine tr tr.α tr.σ n hnz (hσ n) (scaleY (tr.α n) (tr.σ n) D)
        rw [hDeq] at hd
        have e2 : (fun (S : Finset (Fin (tr.p n))) (θ : S → ℝ) (v : ℝ) => epsN M n < dH tr n D S θ v) =
            fun S θ v => epsN M n < dH (trRed tr) n (scaleY (tr.α n) (tr.σ n) D) S θ v := by
          funext S θ v
          rw [hd S θ v]; rfl
        have key' : postProbCap D (mbar n) (fun S θ v => epsN M n < dH tr n D S θ v) =
            postProbCap (scaleY (tr.α n) (tr.σ n) D) (mbar n)
              (fun S θ v => epsN M n < dH (trRed tr) n (scaleY (tr.α n) (tr.σ n) D) S θ v) :=
          key.trans (congrArg (postProbCap (scaleY (tr.α n) (tr.σ n) D) (mbar n)) e2)
        have hp := hpost M (scaleY (tr.α n) (tr.σ n) D) hx
        exact lt_of_lt_of_le hD (key'.trans_le hp)
  calc Pd n {D | Exceptional D ∨
        (n : ℝ) ^ (-(p1_cH A cψ κbar K varkappa * M)) <
          postProbCap D (mbar n) (fun S θ v => epsN M n < dH tr n D S θ v)}
      ≤ Pd n ((fun (D : Data n (tr.p n)) (i : Fin n) => ((D i).1, ((D i).2 - tr.α n) / tr.σ n)) ⁻¹'
          {ω | X.exc ω ∨ (n : ℝ) ^ (-(p1_cH A cψ κbar K varkappa * M)) <
            (X.post ω {d | epsN M n < X.dH ω d}).toReal}) := measure_mono hincl
    _ ≤ Pdred tr Q n {ω | X.exc ω ∨ (n : ℝ) ^ (-(p1_cH A cψ κbar K varkappa * M)) <
          (X.post ω {d | epsN M n < X.dH ω d}).toReal} := Pdred_preimage_le hCP n _
    _ ≤ ENNReal.ofReal ((n : ℝ) ^ (-(p1_cH A cψ κbar K varkappa * M))) := hX

/-! ## 5. Part I(ii): transfer back to `(tr, Q, P)` -/

/-- The parameter record of Part I(ii). -/
def mkSelPar (s : ℕ) (A L cψ κbar K vk φ Cβ cw : ℝ) : SelPar := ⟨s, A, L, cψ, κbar, K, vk, φ, Cβ, cw⟩

/-- `C_sel^ϰ`: `p1_CselKappa s A ϰ` for `s ≥ 1`; `1` in the vacuous case `s = 0`. -/
def CselKappaOf (s : ℕ) (A varkappa : ℝ) : ℝ := if 1 ≤ s then p1_CselKappa s A varkappa else 1

/-- **Corollary 2G, Part I(ii)**, exact signed type of `SmcBvs.cor2g_part1_select`, conditional on
`P1SelInstantiation`. -/
theorem cor2g_part1_select_impl_of_inst (hInst : P1SelInstantiation) (sC : ℕ) (A varkappa : ℝ)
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
        |pipCap D m j - (if j ∈ tr.S0 n then 1 else 0)| ≤ 1 - postModelCap D m (tr.S0 n)) := by
  refine ⟨⟨CselKappaOf sC A varkappa, ?_, ?_⟩, cor2g_part1_pip_det⟩
  · unfold CselKappaOf
    split_ifs with hs
    · exact p1_CselKappa_pos hs hA hvk1 hvk2
    · exact one_pos
  intro L cψ κbar K φ Cβ hL hcψ hκbar hK hφ0 hφ1 hCβ ε hε
  refine ⟨P1Sel.Keps ε sC A cψ κbar varkappa, ?_⟩
  intro cw hcw mbar hmbar tr Q Pd hCP hsp hs1 hdim hsg hnnc hsnr hres hsv hfloor
  have hs : 1 ≤ sC := le_trans (hs1 0) (hsp.card_S0_le 0)
  have hCβ' : p1_CselKappa sC A varkappa < Cβ := by
    unfold CselKappaOf at hCβ
    rwa [ite_eq_left hs] at hCβ
  have hv : (mkSelPar sC A L cψ κbar K varkappa φ Cβ cw).Valid :=
    ⟨hs, hA, hL, hcψ, hκbar, hK, hvk1, hvk2, hφ0, hφ1, hCβ', hcw⟩
  have hσ : ∀ n, 0 < tr.σ n := hCP.σ_pos
  have hs1red : ∀ n : ℕ, 1 ≤ ((trRed tr).S0 n).card := by
    intro n
    rw [trRed_S0 tr n (hσ n)]
    exact hs1 n
  obtain ⟨nIn, hIn⟩ := hInst (mkSelPar sC A L cψ κbar K varkappa φ Cβ cw) hv
    (trRed tr) (Qred tr Q) (Pdred tr Q) mbar
    (candidateProjection_red hCP) (trRed_α tr) (fun n => trRed_σ tr n (hσ n))
    (sparsity_red hsp hσ) hs1red (dimension_red hdim) (subGaussian_red hsg) (noNearCollinearity_red hnnc)
    (boundedSNR_red hsnr hσ) (subGaussianResidual_red hres hσ) (boundedScoreVar_red hsv hσ)
    (smallSetFloorKappa_red hfloor hσ) hmbar
  obtain ⟨hRa, hRb⟩ := P1Sel.cor2g_part1_select_reduced (mkSelPar sC A L cψ κbar K varkappa φ Cβ cw) hv
    (trRed tr) (Pdred tr Q) mbar hmbar (sparsity_red hsp hσ) hs1red (dimension_red hdim)
    (selInputsOf (mkSelPar sC A L cψ κbar K varkappa φ Cβ cw) hv (trRed tr) (Pdred tr Q) mbar nIn hIn)
    ε hε
  constructor
  · -- (a)
    obtain ⟨nε, hnε⟩ := hRa
    refine ⟨max 1 nε, fun n hn => ?_⟩
    have hn1 : 1 ≤ n := le_trans (le_max_left _ _) hn
    have hnε' : nε ≤ n := le_trans (le_max_right _ _) hn
    have hnz : n ≠ 0 := by omega
    have hE : (fun (S : Finset (Fin (tr.p n))) (_ : S → ℝ) (_ : ℝ) => Jsel (trRed tr) φ Cβ n ⊆ S) =
        fun S _ _ => Jsel tr φ Cβ n ⊆ S := by
      funext S θ v
      rw [Jsel_red n (hσ n)]; rfl
    have hincl : {D : Data n (tr.p n) | Exceptional D ∨
          P1Sel.Keps ε sC A cψ κbar varkappa * rNKappa n (tr.p n) varkappa <
            1 - postProbCap D (mbar n) (fun S _ _ => Jsel tr φ Cβ n ⊆ S)} ⊆
        (fun (D : Data n (tr.p n)) (i : Fin n) => ((D i).1, ((D i).2 - tr.α n) / tr.σ n)) ⁻¹'
          {D | Exceptional D ∨
            P1Sel.Keps ε sC A cψ κbar varkappa * rNKappa n (tr.p n) varkappa <
              1 - postProbCap D (mbar n) (fun S _ _ => Jsel (trRed tr) φ Cβ n ⊆ S)} := by
      intro D hD
      show Exceptional (scaleY (tr.α n) (tr.σ n) D) ∨
        P1Sel.Keps ε sC A cψ κbar varkappa * rNKappa n (tr.p n) varkappa <
          1 - postProbCap (scaleY (tr.α n) (tr.σ n) D) (mbar n) (fun S _ _ => Jsel (trRed tr) φ Cβ n ⊆ S)
      have key : postProbCap (scaleY (tr.α n) (tr.σ n) D) (mbar n)
            (fun S _ _ => Jsel (trRed tr) φ Cβ n ⊆ S) =
          postProbCap D (mbar n) (fun S _ _ => Jsel tr φ Cβ n ⊆ S) :=
        (congrArg (postProbCap (scaleY (tr.α n) (tr.σ n) D) (mbar n)) hE).trans
          (postProbCap_scaleY hnz (hσ n) (tr.α n) D (mbar n) _)
      rcases hD with hD | hD
      · exact Or.inl ((exceptional_scaleY (hσ n) (tr.α n) D).2 hD)
      · right
        rw [key]
        exact hD
    calc Pd n {D : Data n (tr.p n) | Exceptional D ∨
          P1Sel.Keps ε sC A cψ κbar varkappa * rNKappa n (tr.p n) varkappa <
            1 - postProbCap D (mbar n) (fun S _ _ => Jsel tr φ Cβ n ⊆ S)}
        ≤ Pd n ((fun (D : Data n (tr.p n)) (i : Fin n) => ((D i).1, ((D i).2 - tr.α n) / tr.σ n)) ⁻¹'
          {D | Exceptional D ∨
            P1Sel.Keps ε sC A cψ κbar varkappa * rNKappa n (tr.p n) varkappa <
              1 - postProbCap D (mbar n) (fun S _ _ => Jsel (trRed tr) φ Cβ n ⊆ S)}) :=
          measure_mono hincl
      _ ≤ Pdred tr Q n {D | Exceptional D ∨
            P1Sel.Keps ε sC A cψ κbar varkappa * rNKappa n (tr.p n) varkappa <
              1 - postProbCap D (mbar n) (fun S _ _ => Jsel (trRed tr) φ Cβ n ⊆ S)} :=
          Pdred_preimage_le hCP n _
      _ ≤ ENNReal.ofReal ε := hnε n hnε'
  · -- (b)
    intro nβ hβ
    obtain ⟨nε, hnε⟩ := hRb nβ (fun n hn => betaMinAt_red (hβ n hn) (hσ n))
    refine ⟨max 1 nε, fun n hn => ?_⟩
    have hn1 : 1 ≤ n := le_trans (le_max_left _ _) hn
    have hnε' : nε ≤ n := le_trans (le_max_right _ _) hn
    have hnz : n ≠ 0 := by omega
    have hS0 : (trRed tr).S0 n = tr.S0 n := trRed_S0 tr n (hσ n)
    obtain ⟨hb1, hb2⟩ := hnε n hnε'
    have hmodel : ∀ D : Data n (tr.p n),
        postModelCap (scaleY (tr.α n) (tr.σ n) D) (mbar n) (tr.S0 n) = postModelCap D (mbar n) (tr.S0 n) := by
      intro D
      have h := postModelCap_affineY hnz (hσ n) (tr.α n) (scaleY (tr.α n) (tr.σ n) D) (mbar n) (tr.S0 n)
      rw [affineY_scaleY (hσ n).ne' (tr.α n) D] at h
      exact h.symm
    have hmpm : ∀ D : Data n (tr.p n),
        mpmCap (scaleY (tr.α n) (tr.σ n) D) (mbar n) = mpmCap D (mbar n) := by
      intro D
      have h := mpmCap_affineY hnz (hσ n) (tr.α n) (scaleY (tr.α n) (tr.σ n) D) (mbar n)
      rw [affineY_scaleY (hσ n).ne' (tr.α n) D] at h
      exact h.symm
    constructor
    · have hincl : {D : Data n (tr.p n) | Exceptional D ∨
            P1Sel.Keps ε sC A cψ κbar varkappa * rNKappa n (tr.p n) varkappa <
              1 - postModelCap D (mbar n) (tr.S0 n)} ⊆
          (fun (D : Data n (tr.p n)) (i : Fin n) => ((D i).1, ((D i).2 - tr.α n) / tr.σ n)) ⁻¹'
            {D | Exceptional D ∨
              P1Sel.Keps ε sC A cψ κbar varkappa * rNKappa n (tr.p n) varkappa <
                1 - postModelCap D (mbar n) ((trRed tr).S0 n)} := by
        intro D hD
        show Exceptional (scaleY (tr.α n) (tr.σ n) D) ∨
          P1Sel.Keps ε sC A cψ κbar varkappa * rNKappa n (tr.p n) varkappa <
            1 - postModelCap (scaleY (tr.α n) (tr.σ n) D) (mbar n) ((trRed tr).S0 n)
        rw [hS0, hmodel D, exceptional_scaleY (hσ n) (tr.α n) D]
        exact hD
      calc Pd n {D : Data n (tr.p n) | Exceptional D ∨
            P1Sel.Keps ε sC A cψ κbar varkappa * rNKappa n (tr.p n) varkappa < 1 - postModelCap D (mbar n) (tr.S0 n)}
          ≤ Pd n ((fun (D : Data n (tr.p n)) (i : Fin n) => ((D i).1, ((D i).2 - tr.α n) / tr.σ n)) ⁻¹'
            {D | Exceptional D ∨
              P1Sel.Keps ε sC A cψ κbar varkappa * rNKappa n (tr.p n) varkappa <
                1 - postModelCap D (mbar n) ((trRed tr).S0 n)}) := measure_mono hincl
        _ ≤ Pdred tr Q n {D | Exceptional D ∨
              P1Sel.Keps ε sC A cψ κbar varkappa * rNKappa n (tr.p n) varkappa <
                1 - postModelCap D (mbar n) ((trRed tr).S0 n)} := Pdred_preimage_le hCP n _
        _ ≤ ENNReal.ofReal ε := hb1
    · intro hpm hhpm
      -- the reduced tie rule `hpm' D' := hpm (affineY α σ D')`
      have hhpm' : ∀ D' : Data n (tr.p n), ¬ Exceptional D' →
          IsHPMCap D' (mbar n) (hpm (affineY (tr.α n) (tr.σ n) D')) := by
        intro D' hD'
        have hne : ¬ Exceptional (affineY (tr.α n) (tr.σ n) D') :=
          fun h => hD' ((exceptional_affineY (hσ n) (tr.α n) D').1 h)
        exact (isHPMCap_affineY hnz (hσ n) (tr.α n) D' (mbar n) _).1 (hhpm _ hne)
      have hb := hb2 (fun D' => hpm (affineY (tr.α n) (tr.σ n) D')) hhpm'
      have hincl : {D : Data n (tr.p n) | Exceptional D ∨ hpm D ≠ tr.S0 n ∨ mpmCap D (mbar n) ≠ tr.S0 n} ⊆
          (fun (D : Data n (tr.p n)) (i : Fin n) => ((D i).1, ((D i).2 - tr.α n) / tr.σ n)) ⁻¹'
            {D | Exceptional D ∨ hpm (affineY (tr.α n) (tr.σ n) D) ≠ (trRed tr).S0 n ∨
              mpmCap D (mbar n) ≠ (trRed tr).S0 n} := by
        intro D hD
        show Exceptional (scaleY (tr.α n) (tr.σ n) D) ∨
          hpm (affineY (tr.α n) (tr.σ n) (scaleY (tr.α n) (tr.σ n) D)) ≠ (trRed tr).S0 n ∨
            mpmCap (scaleY (tr.α n) (tr.σ n) D) (mbar n) ≠ (trRed tr).S0 n
        rw [hS0, hmpm D, affineY_scaleY (hσ n).ne' (tr.α n) D, exceptional_scaleY (hσ n) (tr.α n) D]
        exact hD
      calc Pd n {D : Data n (tr.p n) | Exceptional D ∨ hpm D ≠ tr.S0 n ∨ mpmCap D (mbar n) ≠ tr.S0 n}
          ≤ Pd n ((fun (D : Data n (tr.p n)) (i : Fin n) => ((D i).1, ((D i).2 - tr.α n) / tr.σ n)) ⁻¹'
            {D | Exceptional D ∨ hpm (affineY (tr.α n) (tr.σ n) D) ≠ (trRed tr).S0 n ∨
              mpmCap D (mbar n) ≠ (trRed tr).S0 n}) := measure_mono hincl
        _ ≤ Pdred tr Q n {D | Exceptional D ∨ hpm (affineY (tr.α n) (tr.σ n) D) ≠ (trRed tr).S0 n ∨
              mpmCap D (mbar n) ≠ (trRed tr).S0 n} := Pdred_preimage_le hCP n _
        _ ≤ ENNReal.ofReal ε := hb

end P1Bridge
end Cor2G
end SmcBvs
