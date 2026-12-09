import SmcBvs.Cor2G.CapPosterior
import SmcBvs.Cor2G.DetFacts
import SmcBvs.Cor2G.GenericProb
import SmcBvs.Cor2G.Part1.Thresholds
import SmcBvs.Cor2G.Part1.Tools
import SmcBvs.Cor2G.Part1.Dist
import SmcBvs.Cor2G.Part1.Select
import SmcBvs.Scale.Hellinger

/-!
# Corollary 2G, Part I: the bridge from the reduced cores to the signed statements (W14-P1Bridge)

**Status (W14-P1Bridge, 2026-12-09): PARTIAL, DRAFT, NOT YET COMPILED.** Authoring-only worker (no builds).

What this file proves (0 `sorry` / `admit` / `axiom` / `native_decide`):

1. **Wave-1 hypotheses of `Part1/Tools.lean`, discharged.**
   * `lemBHyp_holds : LemBHyp` from `GenericProb.lean` (`subg_sq_mgf_quarter`, `subg_sq_mean_tail`,
     `subg_mean_tail`; the case `n = 0` is an empty event);
   * `sphereNetHyp_holds : SphereNetHyp` from `exists_sphere_net`, `sym_quad_le_of_quarter_net`,
     `vec_norm_le_of_half_net` (reindexing a finite type `ι` to `Fin (card ι)`, and homogeneity for non-unit `b`);
   * `corrPosDefHyp_of_cp : CandidateProjection tr Q P → CorrPosDefHyp tr` from `DetFacts.lean`.
2. **The unit-variance reduction and transfer back to `(tr, Q, P)`** for both Part I theorems, using
   `CapPosterior.lean` (`trRed`, `Qred`, `Pdred`, `candidateProjection_red`, the `*_red` transfers,
   `Pdred_preimage_le`, `postProbCap_affineY`/`_scaleY`, `postModelCap_affineY`, `mpmCap_affineY`,
   `isHPMCap_affineY`, `Jsel_red`, `betaMinAt_red`) and `Scale/Basic.lean` (`dH_affine`, `exceptional_scaleY`).
3. **(D7) for `Π^w`** (`P1SelInputs.D7`) from `hpmCap_mpmCap_of_half`, and the deterministic PIP clause of
   `cor2g_part1_select` (`cor2g_part1_pip_det`).

What this file does **NOT** prove: the per-`n` instantiation of the reduced-problem interfaces
`P1DistInputs` (`Part1/Dist.lean`) and `P1SelAt` (`Part1/Select.lean`) from the primitive assumptions. These are
isolated as the two explicit `Prop`s `P1DistInstantiation` and `P1SelInstantiation` (reduced units `α = 0`,
`σ = 1`; all quantifiers and onsets exactly as needed by the transfer). Consequently the two main results here are

* `cor2g_part1_dist_impl_of_inst  (h : P1DistInstantiation) : <type of SmcBvs.cor2g_part1_dist>`,
* `cor2g_part1_select_impl_of_inst (h : P1SelInstantiation) : <type of SmcBvs.cor2g_part1_select>`,

i.e. the EXACT signed types, conditional on one instantiation hypothesis each. Once
`P1DistInstantiation` / `P1SelInstantiation` are proved, `cor2g_part1_dist_impl` / `cor2g_part1_select_impl`
are one-liners.

Constants: `c_H = p1_cH A c_ψ κ̄ K ϰ`, `M₀ = p1_M0 s A c_ψ κ̄ K ϰ` (no `c_w`, `mbar`, law), and
`C_sel^ϰ = p1_CselKappa s A ϰ` for `s ≥ 1` (`1` for the vacuous case `s = 0`, where `1 ≤ |S₀| ≤ s` is impossible);
`K_ε = P1Sel.Keps ε s A c_ψ ϰ`.
-/

noncomputable section
open scoped BigOperators ENNReal Matrix
open MeasureTheory ProbabilityTheory Finset Matrix

namespace SmcBvs
namespace Cor2G
namespace P1Bridge

/-! ## 1. Wave-1 hypotheses of `Part1/Tools.lean` -/

section WaveOne

/-- **`LemBHyp` holds** (Lemma B (a)–(c), `GenericProb.lean`). -/
theorem lemBHyp_holds : LemBHyp where
  sq_mgf := by
    intro α _ μ _ X c hX hc _ hmgf
    exact subg_sq_mgf_quarter hX hc hmgf
  sq_tail := by
    intro α _ μ _ X c hX hc h2 hmgf n τ hτ hτ1
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · have hE : ∀ ω : Fin 0 → α, ¬ (τ ≤ |((0 : ℕ) : ℝ)⁻¹ * ∑ i, (X (ω i) ^ 2 - 1)|) := by
        intro ω; simpa using hτ
      calc (Measure.pi fun _ : Fin 0 => μ) {ω | τ ≤ |((0 : ℕ) : ℝ)⁻¹ * ∑ i, (X (ω i) ^ 2 - 1)|}
          ≤ (Measure.pi fun _ : Fin 0 => μ) ∅ := measure_mono fun ω hω => (hE ω hω).elim
        _ = 0 := measure_empty
        _ ≤ _ := zero_le
    · exact subg_sq_mean_tail hX hc h2 hmgf hn hτ hτ1
  mean_tail := by
    intro α _ μ _ X c hX hc _ hmgf n τ hτ
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · have hE : ∀ ω : Fin 0 → α, ¬ (τ ≤ |((0 : ℕ) : ℝ)⁻¹ * ∑ i, X (ω i)|) := by
        intro ω; simpa using hτ
      calc (Measure.pi fun _ : Fin 0 => μ) {ω | τ ≤ |((0 : ℕ) : ℝ)⁻¹ * ∑ i, X (ω i)|}
          ≤ (Measure.pi fun _ : Fin 0 => μ) ∅ := measure_mono fun ω hω => (hE ω hω).elim
        _ = 0 := measure_empty
        _ ≤ _ := zero_le
    · exact subg_mean_tail hX hc hmgf hn hτ

/-- Reindexing a dot product along an equivalence. -/
lemma dot_comp_equiv {ι κ : Type*} [Fintype ι] [Fintype κ] (e : ι ≃ κ) (x y : κ → ℝ) :
    (x ∘ e) ⬝ᵥ (y ∘ e) = x ⬝ᵥ y := by
  show ∑ i, x (e i) * y (e i) = ∑ k, x k * y k
  exact e.sum_comp (fun k => x k * y k)

/-- Reindexing a matrix-vector product along an equivalence. -/
lemma submatrix_mulVec_comp {ι κ : Type*} [Fintype ι] [Fintype κ] (e : ι ≃ κ) (F : Matrix κ κ ℝ)
    (x : κ → ℝ) : (F.submatrix e e) *ᵥ (x ∘ e) = (F *ᵥ x) ∘ e := by
  funext i
  show ∑ j, F (e i) (e j) * x (e j) = ∑ k, F (e i) k * x k
  exact e.sum_comp (fun k => F (e i) k * x k)

/-- Reindexing a quadratic form along `e.symm`. -/
lemma quad_reindex {ι : Type*} [Fintype ι] {d : ℕ} (e : ι ≃ Fin d) (F : Matrix ι ι ℝ) (x : ι → ℝ) :
    x ⬝ᵥ F *ᵥ x = (x ∘ e.symm) ⬝ᵥ (F.submatrix e.symm e.symm) *ᵥ (x ∘ e.symm) := by
  rw [submatrix_mulVec_comp e.symm F x, dot_comp_equiv e.symm]

lemma comp_symm_comp {ι : Type*} {d : ℕ} (e : ι ≃ Fin d) (a : Fin d → ℝ) : (a ∘ e) ∘ e.symm = a := by
  funext i; simp

/-- **`SphereNetHyp` holds** (spherical nets, `GenericProb.lean`). -/
theorem sphereNetHyp_holds : SphereNetHyp where
  quarter := by
    intro ι _ _
    classical
    obtain ⟨e⟩ : Nonempty (ι ≃ Fin (Fintype.card ι)) := ⟨Fintype.equivFin ι⟩
    obtain ⟨N0, hN0u, hN0c, hN0net⟩ :=
      exists_sphere_net (Fintype.card ι) (ρ := 1 / 4) (by norm_num) (by norm_num)
    refine ⟨N0.image (fun a => a ∘ e), ?_, ?_, ?_⟩
    · have h9 : (1 + 2 / (1 / 4 : ℝ)) = 9 := by norm_num
      rw [h9] at hN0c
      have h9' : N0.card ≤ 9 ^ Fintype.card ι := by exact_mod_cast hN0c
      exact le_trans Finset.card_image_le h9'
    · intro a ha
      obtain ⟨a0, ha0, rfl⟩ := Finset.mem_image.mp ha
      rw [dot_comp_equiv e a0 a0]
      exact hN0u a0 ha0
    · intro F hF c hc b
      have hF' : (F.submatrix e.symm e.symm).IsSymm := by
        show (F.submatrix e.symm e.symm)ᵀ = F.submatrix e.symm e.symm
        rw [Matrix.transpose_submatrix, hF]
      have hunit : ∀ a ∈ N0, |a ⬝ᵥ (F.submatrix e.symm e.symm) *ᵥ a| ≤ c := by
        intro a ha
        have h1 := hc (a ∘ e) (Finset.mem_image.mpr ⟨a, ha, rfl⟩)
        rw [quad_reindex e F (a ∘ e), comp_symm_comp e a] at h1
        exact h1
      have hsym := sym_quad_le_of_quarter_net (F.submatrix e.symm e.symm) hF' N0 hN0net hN0u hunit
      rw [quad_reindex e F b, ← dot_comp_equiv e.symm b b]
      rcases eq_or_lt_of_le (gp_dot_self_nonneg (b ∘ e.symm)) with h0 | hpos
      · have hu0 : b ∘ e.symm = 0 := dotProduct_self_eq_zero.mp h0.symm
        rw [hu0]
        simp
      · -- normalise `u = b ∘ e.symm` to the unit vector `v = u / ‖u‖` and use homogeneity
        obtain ⟨u, hu⟩ : ∃ u, u = b ∘ e.symm := ⟨_, rfl⟩
        rw [← hu] at hpos ⊢
        obtain ⟨G, hG⟩ : ∃ G, G = F.submatrix e.symm e.symm := ⟨_, rfl⟩
        rw [← hG] at hsym ⊢
        obtain ⟨r, hr⟩ : ∃ r, r = Real.sqrt (u ⬝ᵥ u) := ⟨_, rfl⟩
        have hr0 : 0 < r := by rw [hr]; exact Real.sqrt_pos.mpr hpos
        have hr2 : r ^ 2 = u ⬝ᵥ u := by rw [hr]; exact Real.sq_sqrt hpos.le
        have hrne : r ≠ 0 := hr0.ne'
        obtain ⟨v, hv⟩ : ∃ v : Fin (Fintype.card ι) → ℝ, v = r⁻¹ • u := ⟨_, rfl⟩
        have hvv : v ⬝ᵥ v = 1 := by
          rw [hv]
          simp only [smul_dotProduct, dotProduct_smul, smul_eq_mul]
          rw [← hr2]
          field_simp
        have huv : u = r • v := by
          rw [hv, smul_smul, mul_inv_cancel₀ hrne, one_smul]
        have hquad : u ⬝ᵥ G *ᵥ u = r ^ 2 * (v ⬝ᵥ G *ᵥ v) := by
          rw [huv, Matrix.mulVec_smul, smul_dotProduct, dotProduct_smul, smul_eq_mul, smul_eq_mul]
          ring
        have hvq := hsym v hvv
        rw [hquad, abs_mul, abs_of_nonneg (by positivity : (0 : ℝ) ≤ r ^ 2), ← hr2]
        have hr2' : 0 ≤ r ^ 2 := by positivity
        calc r ^ 2 * |v ⬝ᵥ G *ᵥ v| ≤ r ^ 2 * (2 * c) := mul_le_mul_of_nonneg_left hvq hr2'
          _ = 2 * c * r ^ 2 := by ring
  half := by
    intro ι _ _
    classical
    obtain ⟨e⟩ : Nonempty (ι ≃ Fin (Fintype.card ι)) := ⟨Fintype.equivFin ι⟩
    obtain ⟨N0, hN0u, hN0c, hN0net⟩ :=
      exists_sphere_net (Fintype.card ι) (ρ := 1 / 2) (by norm_num) (by norm_num)
    refine ⟨N0.image (fun a => a ∘ e), ?_, ?_, ?_⟩
    · have h5 : (1 + 2 / (1 / 2 : ℝ)) = 5 := by norm_num
      rw [h5] at hN0c
      have h5' : N0.card ≤ 5 ^ Fintype.card ι := by exact_mod_cast hN0c
      exact le_trans Finset.card_image_le h5'
    · intro a ha
      obtain ⟨a0, ha0, rfl⟩ := Finset.mem_image.mp ha
      rw [dot_comp_equiv e a0 a0]
      exact hN0u a0 ha0
    · intro m c hc0 hc
      have hdot : ∀ a : Fin (Fintype.card ι) → ℝ, (a ∘ e) ⬝ᵥ m = a ⬝ᵥ (m ∘ e.symm) := by
        intro a
        rw [← dot_comp_equiv e.symm (a ∘ e) m, comp_symm_comp e a]
      have h := vec_norm_le_of_half_net N0 hN0net (m ∘ e.symm) hc0 (fun a ha => by
        have h1 := hc (a ∘ e) (Finset.mem_image.mpr ⟨a, ha, rfl⟩)
        rw [hdot a] at h1
        exact h1)
      rwa [dot_comp_equiv e.symm m m] at h

/-- **`CorrPosDefHyp` holds** under A9″ (`DetFacts.lean`, `CandidateProjection.corrMat_posDef`). -/
theorem corrPosDefHyp_of_cp {tr : TruthSeq} {Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)}
    {P : ∀ n, Measure (Data n (tr.p n))} (h : CandidateProjection tr Q P) : CorrPosDefHyp tr :=
  fun n T => h.corrMat_posDef n T

end WaveOne

/-! ## 2. The instantiation interfaces (reduced units `α = 0`, `σ = 1`) -/

/-- The parameter record of Part I(i) built from the theorem's constants. -/
def mkP1Par (s : ℕ) (A L cψ κbar K vk cw : ℝ) (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ)
    (hκbar : 0 < κbar) (hK : 1 ≤ K) (hvk1 : 1 ≤ vk) (hvk2 : vk < 1 + 1 / (2 * A)) (hcw : 0 < cw) :
    P1Par :=
  ⟨s, A, L, cψ, κbar, K, vk, cw, hA, hL, hcψ, hκbar, hK, hvk1, hvk2, hcw⟩

/-- **Missing input of Part I(i) (NOT proved here).** In reduced units, under A9″, A10, candidate A3–A6, (R1), (R2)
and the window condition on `mbar`, from some `n_In` on there is a reduced problem `X` on the data space with
`X.μ = P n` that satisfies `P1DistInputs`, counts every exceptional data set as a failure, and dominates the
size-capped posterior probability of `{d_H > ε_n}` off its failure set. -/
def P1DistInstantiation : Prop :=
  ∀ (P : P1Par) (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
    (Pd : ∀ n, Measure (Data n (tr.p n))) (mbar : ℕ → ℕ),
    CandidateProjection tr Q Pd → (∀ n, tr.α n = 0) → (∀ n, tr.σ n = 1) →
    Sparsity tr P.s → Dimension tr P.A → SubGaussian tr P.L → NoNearCollinearity tr P.cψ →
    BoundedSNR tr P.κbar → SubGaussianResidual tr Q P.K → BoundedScoreVar tr Q P.vk →
    (∀ n : ℕ, (P.s : ℝ) ≤ P.cw * Real.log n → P.s ≤ mbar n ∧ (mbar n : ℝ) ≤ P.cw * Real.log n) →
    ∃ nIn : ℕ, ∀ n : ℕ, nIn ≤ n →
      ∃ (Dr : Type) (_ : MeasurableSpace Dr) (X : RedSetting P n (Data n (tr.p n)) Dr),
        X.μ = Pd n ∧ P1DistInputs P n X ∧ (∀ D, Exceptional D → X.exc D) ∧
        ∀ (M : ℝ) (D : Data n (tr.p n)), ¬ X.exc D →
          postProbCap D (mbar n) (fun S θ v => epsN M n < dH tr n D S θ v)
            ≤ (X.post D {d | epsN M n < X.dH D d}).toReal

/-- **Missing input of Part I(ii) (NOT proved here).** In reduced units, under the hypotheses of Part I(ii), from
some `n_In` on the per-`n` prerequisite structure `P1SelAt` exists. ((D7) is supplied in §3 below.) -/
def P1SelInstantiation : Prop :=
  ∀ (pp : SelPar), pp.Valid → ∀ (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
    (Pd : ∀ n, Measure (Data n (tr.p n))) (mbar : ℕ → ℕ),
    CandidateProjection tr Q Pd → (∀ n, tr.α n = 0) → (∀ n, tr.σ n = 1) →
    Sparsity tr pp.s → (∀ n : ℕ, 1 ≤ (tr.S0 n).card) → Dimension tr pp.A → SubGaussian tr pp.L →
    NoNearCollinearity tr pp.cψ → BoundedSNR tr pp.κbar → SubGaussianResidual tr Q pp.K →
    BoundedScoreVar tr Q pp.vk → SmallSetFloorKappa tr pp.A pp.vk pp.φ →
    (∀ n : ℕ, (pp.s : ℝ) ≤ pp.cw * Real.log n → pp.s ≤ mbar n ∧ (mbar n : ℝ) ≤ pp.cw * Real.log n) →
    ∃ nIn : ℕ, ∀ n : ℕ, nIn ≤ n →
      Nonempty (P1Sel.P1SelAt pp n (tr.p n) (tr.S0 n) (mbar n) (Pd n) (fun j => tr.beff n j)
        (fun w => variance (tr.wz n w) (tr.Px n)))

/-! ## 3. (D7) and the assembly of `P1SelInputs` -/

/-- `P1SelInputs` from the per-`n` structures, with (D7) for `Π^w` proved from `hpmCap_mpmCap_of_half`. -/
def selInputsOf (pp : SelPar) (tr : TruthSeq) (Pd : ∀ n, Measure (Data n (tr.p n))) (mbar : ℕ → ℕ)
    (nIn : ℕ)
    (h : ∀ n : ℕ, nIn ≤ n →
      Nonempty (P1Sel.P1SelAt pp n (tr.p n) (tr.S0 n) (mbar n) (Pd n) (fun j => tr.beff n j)
        (fun w => variance (tr.wz n w) (tr.Px n)))) :
    P1Sel.P1SelInputs pp tr Pd mbar where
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
  obtain ⟨Dr, instDr, X, hμ, hI, hexc, hpost⟩ := hIn n hnIn
  have hX := hn0 n hn0' X hI
  rw [hμ] at hX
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
  refine ⟨P1Sel.Keps ε sC A cψ varkappa, ?_⟩
  intro cw hcw mbar hmbar tr Q Pd hCP hsp hs1 hdim hsg hnnc hsnr hres hsv hfloor
  have hs : 1 ≤ sC := le_trans (hs1 0) (hsp.card_S0_le 0)
  have hCβ' : p1_CselKappa sC A varkappa < Cβ := by
    unfold CselKappaOf at hCβ
    rwa [if_pos hs] at hCβ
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
    (selInputsOf (mkSelPar sC A L cψ κbar K varkappa φ Cβ cw) (trRed tr) (Pdred tr Q) mbar nIn hIn) ε hε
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
          P1Sel.Keps ε sC A cψ varkappa * rNKappa n (tr.p n) varkappa <
            1 - postProbCap D (mbar n) (fun S _ _ => Jsel tr φ Cβ n ⊆ S)} ⊆
        (fun (D : Data n (tr.p n)) (i : Fin n) => ((D i).1, ((D i).2 - tr.α n) / tr.σ n)) ⁻¹'
          {D | Exceptional D ∨
            P1Sel.Keps ε sC A cψ varkappa * rNKappa n (tr.p n) varkappa <
              1 - postProbCap D (mbar n) (fun S _ _ => Jsel (trRed tr) φ Cβ n ⊆ S)} := by
      intro D hD
      show Exceptional (scaleY (tr.α n) (tr.σ n) D) ∨
        P1Sel.Keps ε sC A cψ varkappa * rNKappa n (tr.p n) varkappa <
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
          P1Sel.Keps ε sC A cψ varkappa * rNKappa n (tr.p n) varkappa <
            1 - postProbCap D (mbar n) (fun S _ _ => Jsel tr φ Cβ n ⊆ S)}
        ≤ Pd n ((fun (D : Data n (tr.p n)) (i : Fin n) => ((D i).1, ((D i).2 - tr.α n) / tr.σ n)) ⁻¹'
          {D | Exceptional D ∨
            P1Sel.Keps ε sC A cψ varkappa * rNKappa n (tr.p n) varkappa <
              1 - postProbCap D (mbar n) (fun S _ _ => Jsel (trRed tr) φ Cβ n ⊆ S)}) :=
          measure_mono hincl
      _ ≤ Pdred tr Q n {D | Exceptional D ∨
            P1Sel.Keps ε sC A cψ varkappa * rNKappa n (tr.p n) varkappa <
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
            P1Sel.Keps ε sC A cψ varkappa * rNKappa n (tr.p n) varkappa < 1 - postModelCap D (mbar n) (tr.S0 n)} ⊆
          (fun (D : Data n (tr.p n)) (i : Fin n) => ((D i).1, ((D i).2 - tr.α n) / tr.σ n)) ⁻¹'
            {D | Exceptional D ∨
              P1Sel.Keps ε sC A cψ varkappa * rNKappa n (tr.p n) varkappa <
                1 - postModelCap D (mbar n) ((trRed tr).S0 n)} := by
        intro D hD
        show Exceptional (scaleY (tr.α n) (tr.σ n) D) ∨
          P1Sel.Keps ε sC A cψ varkappa * rNKappa n (tr.p n) varkappa <
            1 - postModelCap (scaleY (tr.α n) (tr.σ n) D) (mbar n) ((trRed tr).S0 n)
        rw [hS0, hmodel D, exceptional_scaleY (hσ n) (tr.α n) D]
        exact hD
      calc Pd n {D : Data n (tr.p n) | Exceptional D ∨
            P1Sel.Keps ε sC A cψ varkappa * rNKappa n (tr.p n) varkappa < 1 - postModelCap D (mbar n) (tr.S0 n)}
          ≤ Pd n ((fun (D : Data n (tr.p n)) (i : Fin n) => ((D i).1, ((D i).2 - tr.α n) / tr.σ n)) ⁻¹'
            {D | Exceptional D ∨
              P1Sel.Keps ε sC A cψ varkappa * rNKappa n (tr.p n) varkappa <
                1 - postModelCap D (mbar n) ((trRed tr).S0 n)}) := measure_mono hincl
        _ ≤ Pdred tr Q n {D | Exceptional D ∨
              P1Sel.Keps ε sC A cψ varkappa * rNKappa n (tr.p n) varkappa <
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
