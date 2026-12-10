import SmcBvs.Cor2G.Part1.Bridge
import SmcBvs.Cor2G.Part1.RowInst

/-!
# Corollary 2G, Part I(i): the draw layer on the data space

The concrete row setting `mkRow` and its inputs `coreInputs_mkRow` live in `Part1/RowInst.lean` (same namespace
`P1Inst`). This file adds the draw layer (`LEAN_SKETCH_PART1.md` v5 §2.2, §4.1, row DistInst):

* `mkRed := { toRowSetting := mkRow …, post := …, … }`, the reduced problem on `Ω = Data n p` (reduced units
  `α = 0`, `σ = 1`) with a given draw space;
* `PostFacts`, the draw-space fields of `P1DistInputs` (closed form of `π^w`, measurability, the conditional laws
  (D9), `muErr_le`, nonnegativity) together with the window inequality (D8) on `ℰ₃`;
* `P1DistPostResidual`, the existence of a draw space with `PostFacts` dominating `postProbCap` off `excF`
  (proved in `Part1/PostResid.lean`);
* `inputs_mkRed` = `coreInputs_mkRow` + `PostFacts`;
* `p1DistInstantiation_of_residual : P1DistPostResidual → P1Bridge.P1DistInstantiation` and
  `cor2g_part1_dist_of_residual`.
-/

set_option linter.unusedVariables false
set_option linter.unusedSectionVars false

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory

namespace SmcBvs
namespace Cor2G
namespace P1Inst

/-! ## 1. The draw layer on the data space -/

/-- **The concrete reduced problem** on the data space at sample size `n` (reduced units): the row setting `mkRow`
with law `μ` and cap `mbar`, and a given draw space. -/
def mkRed (P : P1Par) (tr : TruthSeq) (n mbar : ℕ) (hp2 : 2 ≤ tr.p n)
    (hpA : (tr.p n : ℝ) ≤ (n : ℝ) ^ P.A) (hS0 : (tr.S0 n).card ≤ P.s) (hm1 : P.s ≤ mbar)
    (hm2 : (mbar : ℝ) ≤ P.cw * Real.log n) (μ : Measure (Data n (tr.p n)))
    {Dr : Type} [MeasurableSpace Dr] (post : Data n (tr.p n) → Measure Dr)
    (mdl : Dr → Finset (Fin (tr.p n))) (vD : Dr → ℝ) (chiD muErr dHd : Data n (tr.p n) → Dr → ℝ) :
    RedSetting P n (Data n (tr.p n)) Dr μ (tr.p n) (tr.S0 n) mbar :=
  { toRowSetting := mkRow P tr n mbar hp2 hpA hS0 hm1 hm2 μ
    post := post
    mdl := mdl
    vD := vD
    chiD := chiD
    muErr := muErr
    dH := dHd }

/-! ## 2. The residual: the posterior/draw part (proved in `PostResid`) -/

/-- The draw-space fields of `P1DistInputs` (verbatim) and (D8) on `ℰ₃`. -/
structure PostFacts {P : P1Par} {n : ℕ} {Ω : Type*} [MeasurableSpace Ω] {Dr : Type*} [MeasurableSpace Dr]
    {μ : Measure Ω} {p : ℕ} {S0 : Finset (Fin p)} {mbar : ℕ}
    (X : RedSetting P n Ω Dr μ p S0 mbar) : Prop where
  post_out : ∀ ω, ¬ X.exc ω → X.post ω {d | X.mdl d ∉ X.toRowSetting.Omw} = 0
  post_model : ∀ ω, ¬ X.exc ω → ∀ S ∈ X.toRowSetting.Omw,
    X.post ω {d | X.mdl d = S} =
      ENNReal.ofReal (X.toRowSetting.ell ω S / ∑ S' ∈ X.toRowSetting.Omw, X.toRowSetting.ell ω S')
  mdl_meas : ∀ S, MeasurableSet {d : Dr | X.mdl d = S}
  vD_meas : Measurable X.vD
  vD_pos : ∀ d, 0 < X.vD d
  chiD_meas : ∀ ω, Measurable (X.chiD ω)
  Gup : ∀ ω, ¬ X.exc ω → ∀ S ∈ X.toRowSetting.Omw, ∀ l : ℝ, 0 ≤ l → l < 1 →
    ∫⁻ d in {d | X.mdl d = S}, ENNReal.ofReal (Real.exp (l * X.GS ω S d)) ∂(X.post ω)
      ≤ ENNReal.ofReal (X.piw ω S * (1 - l) ^ (-X.toRowSetting.nu))
  Glo : ∀ ω, ¬ X.exc ω → ∀ S ∈ X.toRowSetting.Omw, ∀ l : ℝ, 0 ≤ l →
    ∫⁻ d in {d | X.mdl d = S}, ENNReal.ofReal (Real.exp (l * -X.GS ω S d)) ∂(X.post ω)
      ≤ ENNReal.ofReal (X.piw ω S * (1 + l) ^ (-X.toRowSetting.nu))
  chiM : ∀ ω, ¬ X.exc ω → ∀ S ∈ X.toRowSetting.Omw,
    ∫⁻ d in {d | X.mdl d = S}, ENNReal.ofReal (Real.exp (1 / 4 * X.chiD ω d)) ∂(X.post ω)
      ≤ ENNReal.ofReal (X.piw ω S * 2 ^ ((S.card : ℝ) / 2))
  muErr_le : ∀ ω d, X.muErr ω d ≤ 2 * X.vD d * X.chiD ω d + 2 * X.ctr ω (X.mdl d)
  chiD_nn : ∀ ω d, 0 ≤ X.chiD ω d
  dH_nn : ∀ ω d, 0 ≤ X.dH ω d
  D8 : ∀ (δ : ℝ) (ω : Ω), δ ≤ 1 / 8 → X.E3 δ ω → ∀ d : Dr, X.mdl d ∈ X.toRowSetting.Omw →
    X.dH ω d ^ 2 ≤ (X.vD d - 1) ^ 2 + (X.eb ω ^ 2 + X.muErr ω d / n) / 2

/-- **Residual input of Part I(i)** (proved in `PostResid`): under the hypotheses of `P1DistInstantiation`, from
some `n_post` on, for the concrete row quantities of `mkRow`, there is a draw space carrying the size-capped
posterior with the properties `PostFacts`, dominating `postProbCap` of `{d_H > ε}` off the failure set `excF`. -/
def P1DistPostResidual : Prop :=
  ∀ (P : P1Par) (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
    (Pd : ∀ n, Measure (Data n (tr.p n))) (mbar : ℕ → ℕ),
    CandidateProjection tr Q Pd → (∀ n, tr.α n = 0) → (∀ n, tr.σ n = 1) →
    Sparsity tr P.s → Dimension tr P.A → SubGaussian tr P.L → NoNearCollinearity tr P.cψ →
    BoundedSNR tr P.κbar → SubGaussianResidual tr Q P.K → BoundedScoreVar tr Q P.vk →
    (∀ n : ℕ, (P.s : ℝ) ≤ P.cw * Real.log n → P.s ≤ mbar n ∧ (mbar n : ℝ) ≤ P.cw * Real.log n) →
    ∃ nPost : ℕ, ∀ n : ℕ, nPost ≤ n →
      ∀ (hp2 : 2 ≤ tr.p n) (hpA : (tr.p n : ℝ) ≤ (n : ℝ) ^ P.A) (hS0 : (tr.S0 n).card ≤ P.s)
        (hm1 : P.s ≤ mbar n) (hm2 : (mbar n : ℝ) ≤ P.cw * Real.log n),
      ∃ (Dr : Type) (_ : MeasurableSpace Dr) (post : Data n (tr.p n) → Measure Dr)
        (mdl : Dr → Finset (Fin (tr.p n))) (vD : Dr → ℝ) (chiD muErr dHd : Data n (tr.p n) → Dr → ℝ),
        PostFacts (mkRed P tr n (mbar n) hp2 hpA hS0 hm1 hm2 (Pd n) post mdl vD chiD muErr dHd) ∧
        ∀ (M : ℝ) (D : Data n (tr.p n)), ¬ excF D →
          postProbCap D (mbar n) (fun S θ v => epsN M n < dH tr n D S θ v)
            ≤ (post D {d | epsN M n < dHd D d}).toReal

/-! ## 3. The inputs of Part I(i) for the concrete reduced problem -/

/-- **`P1DistInputs` for `mkRed`**: the row inputs `coreInputs_mkRow` and the posterior part `PostFacts`. -/
theorem inputs_mkRed (P : P1Par) (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
    (Pd : ∀ n, Measure (Data n (tr.p n))) (n mbar : ℕ)
    (hCP : CandidateProjection tr Q Pd) (hσ : ∀ n, tr.σ n = 1) (hsg : SubGaussian tr P.L)
    (hsnr : BoundedSNR tr P.κbar) (hres : SubGaussianResidual tr Q P.K)
    (hn3 : 3 ≤ n) (hq1 : 1 ≤ P.q n) (hsmq : P.s + mbar ≤ P.q n)
    (hSG : SubGaussianWin tr P.L (P.q n) n) (hR2 : ScoreVarWin tr Q P.vk (P.q n) n)
    (hA5 : ∀ T : Finset (Fin (tr.p n)), T.Nonempty → T.card ≤ P.q n →
      P.cψ ≤ n * lambdaMin (corrMat tr n T))
    (hp2 : 2 ≤ tr.p n) (hpA : (tr.p n : ℝ) ≤ (n : ℝ) ^ P.A) (hS0 : (tr.S0 n).card ≤ P.s)
    (hm1 : P.s ≤ mbar) (hm2 : (mbar : ℝ) ≤ P.cw * Real.log n)
    {Dr : Type} [MeasurableSpace Dr] (post : Data n (tr.p n) → Measure Dr)
    (mdl : Dr → Finset (Fin (tr.p n))) (vD : Dr → ℝ) (chiD muErr dHd : Data n (tr.p n) → Dr → ℝ)
    (hPF : PostFacts (mkRed P tr n mbar hp2 hpA hS0 hm1 hm2 (Pd n) post mdl vD chiD muErr dHd)) :
    P1DistInputs P n (mkRed P tr n mbar hp2 hpA hS0 hm1 hm2 (Pd n) post mdl vD chiD muErr dHd) :=
  { core := coreInputs_mkRow P tr Q Pd n mbar hCP hσ hsg hsnr hres hn3 hq1 hsmq hSG hR2 hA5
      hp2 hpA hS0 hm1 hm2
    post_out := hPF.post_out
    post_model := hPF.post_model
    mdl_meas := hPF.mdl_meas
    vD_meas := hPF.vD_meas
    vD_pos := hPF.vD_pos
    chiD_meas := hPF.chiD_meas
    Gup := hPF.Gup
    Glo := hPF.Glo
    chiM := hPF.chiM
    muErr_le := hPF.muErr_le
    chiD_nn := hPF.chiD_nn
    dH_nn := hPF.dH_nn
    D8 := hPF.D8 }

/-! ## 4. Main results (conditional on the posterior residual) -/

/-- **`P1DistInstantiation` from the posterior residual.** -/
theorem p1DistInstantiation_of_residual (hR : P1DistPostResidual) : P1Bridge.P1DistInstantiation := by
  intro P tr Q Pd mbar hCP hα hσ hsp hdim hsg hnnc hsnr hres hsv hwin
  obtain ⟨nPost, hPost⟩ := hR P tr Q Pd mbar hCP hα hσ hsp hdim hsg hnnc hsnr hres hsv hwin
  obtain ⟨nA, hA⟩ := exists_nA P tr Q hsg hnnc hsv
  refine ⟨max nPost nA, fun n hn => ?_⟩
  have hnP : nPost ≤ n := le_trans (le_max_left _ _) hn
  have hnA : nA ≤ n := le_trans (le_max_right _ _) hn
  obtain ⟨h3, -, hsl, hq1, hsmq, hSG, hR2, hA5⟩ := hA n hnA
  obtain ⟨hp2, hpA⟩ := hdim.bounds n (by omega)
  obtain ⟨hm1, hm2⟩ := hwin n hsl
  have hS0 : (tr.S0 n).card ≤ P.s := hsp.card_S0_le n
  obtain ⟨Dr, instDr, post, mdl, vD, chiD, muErr, dHd, hPF, hdom⟩ := hPost n hnP hp2 hpA hS0 hm1 hm2
  exact ⟨Dr, instDr, mkRed P tr n (mbar n) hp2 hpA hS0 hm1 hm2 (Pd n) post mdl vD chiD muErr dHd,
    inputs_mkRed P tr Q Pd n (mbar n) hCP hσ hsg hsnr hres h3 hq1 (hsmq (mbar n) hm2) hSG hR2 hA5
      hp2 hpA hS0 hm1 hm2 post mdl vD chiD muErr dHd hPF,
    fun D hD => Or.inl hD, hdom⟩

/-- **Corollary 2G, Part I(i)**, exact signed type of `SmcBvs.cor2g_part1_dist`, conditional on the posterior
residual `P1DistPostResidual` only. -/
theorem cor2g_part1_dist_of_residual (hR : P1DistPostResidual)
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
            ≤ ENNReal.ofReal ((n : ℝ) ^ (-(cH * M))) :=
  P1Bridge.cor2g_part1_dist_impl_of_inst (p1DistInstantiation_of_residual hR)
    sC A L cψ κbar K varkappa hA hL hcψ hκbar hK hvk1 hvk2

end P1Inst
end Cor2G
end SmcBvs
