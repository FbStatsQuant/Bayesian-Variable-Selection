import SmcBvs.ThmS.Statement
import SmcBvs.Scale.Basic

/-!
# THM2 Part D, Step 1: reduction to unit noise (`THM2.md` §4 Part D Step 1)

The reduced truth `red tr := tr.affine tr.α tr.σ` has `α = 0`, `σ = 1`, coefficients `β*/σ*`, the same design law,
the same `S₀`, the same standardised effects `b_j`, hence the same `J_n`, the same A7′(b) and the same window index
`n_{C_q+1}` (A4, A5 and A7′ are statements about `Pₓ`, which is unchanged). `SelAssumptions` transfers with the same
constants (`selAssumptions_red`). The data map `D ↦ scaleY α σ D` (`ỹ = (y − α)/σ`) carries the data law to the reduced
data law (`iidLaw_affine`), keeps exceptional data sets and every posterior probability (`postProb_affineY`); so
failure probabilities (`prob_le_red`) and outer expectations (`outerExpLE_of_red`) transfer.
-/

noncomputable section
open scoped ENNReal
open MeasureTheory ProbabilityTheory Finset

namespace SmcBvs
namespace TS
namespace PD

variable {n p : ℕ}

/-- The reduced (unit-noise) truth of Step 1. -/
abbrev red (tr : TruthSeq) : TruthSeq := tr.affine tr.α tr.σ

lemma red_α (tr : TruthSeq) (n : ℕ) : (red tr).α n = 0 := by
  show (tr.α n - tr.α n) / tr.σ n = 0
  rw [sub_self, zero_div]

lemma red_σ (tr : TruthSeq) {n : ℕ} (hσ : 0 < tr.σ n) : (red tr).σ n = 1 := by
  show tr.σ n / tr.σ n = 1
  exact div_self hσ.ne'

lemma red_S0 (tr : TruthSeq) {n : ℕ} (hσ : 0 < tr.σ n) : (red tr).S0 n = tr.S0 n :=
  S0_affine tr tr.α tr.σ n hσ.ne'

lemma red_beff (tr : TruthSeq) {n : ℕ} (hσ : 0 < tr.σ n) (j : Fin (tr.p n)) :
    (red tr).beff n j = tr.beff n j :=
  beff_affine tr tr.α tr.σ n hσ j

lemma red_nWindow (tr : TruthSeq) (s : ℕ) (A L cψ : ℝ) :
    nWindow (red tr) s A L cψ = nWindow tr s A L cψ := rfl

lemma mem_Jsel {tr : TruthSeq} {φ Cβ : ℝ} {n : ℕ} {j : Fin (tr.p n)} :
    j ∈ Jsel tr φ Cβ n ↔ j ∈ tr.S0 n ∧ Cβ * tNp n (tr.p n) ≤ φ * tr.beff n j := by
  classical
  unfold Jsel
  exact Finset.mem_filter

lemma red_Jsel (tr : TruthSeq) {n : ℕ} (hσ : 0 < tr.σ n) (φ Cβ : ℝ) :
    Jsel (red tr) φ Cβ n = Jsel tr φ Cβ n := by
  ext j
  have e1 : j ∈ (red tr).S0 n ↔ j ∈ tr.S0 n := by
    constructor
    · intro h; exact (red_S0 tr hσ) ▸ h
    · intro h; exact (red_S0 tr hσ).symm ▸ h
  have e2 := red_beff tr hσ j
  constructor
  · intro h
    obtain ⟨h1, h2⟩ := mem_Jsel.1 h
    exact mem_Jsel.2 ⟨e1.1 h1, le_of_le_of_eq h2 (congrArg (φ * ·) e2)⟩
  · intro h
    obtain ⟨h1, h2⟩ := mem_Jsel.1 h
    exact mem_Jsel.2 ⟨e1.2 h1, le_of_le_of_eq h2 (congrArg (φ * ·) e2.symm)⟩

lemma red_betaMin (tr : TruthSeq) {n : ℕ} (hσ : 0 < tr.σ n) (φ Cβ : ℝ) :
    BetaMinAt (red tr) φ Cβ n ↔ BetaMinAt tr φ Cβ n := by
  have e1 : ∀ j, j ∈ (red tr).S0 n ↔ j ∈ tr.S0 n := fun j => by
    constructor
    · intro h; exact (red_S0 tr hσ) ▸ h
    · intro h; exact (red_S0 tr hσ).symm ▸ h
  constructor
  · intro h j hj
    exact le_of_le_of_eq (h j ((e1 j).2 hj)) (congrArg (φ * ·) (red_beff tr hσ j))
  · intro h j hj
    exact le_of_le_of_eq (h j ((e1 j).1 hj)) (congrArg (φ * ·) (red_beff tr hσ j).symm)

/-- **Step 1: the assumptions transfer to the reduced truth with the same constants.** -/
theorem selAssumptions_red {tr : TruthSeq} {P : ∀ n, Measure (Data n (tr.p n))} {s : ℕ}
    {A L cψ κbar φ : ℝ} (h : SelAssumptions tr P s A L cψ κbar φ) :
    SelAssumptions (red tr) (fun m => (red tr).iidLaw m) s A L cψ κbar φ := by
  have hσ : ∀ m, 0 < tr.σ m := h.gl.σ_pos
  refine ⟨⟨fun m => div_pos (hσ m) (hσ m), fun _ => rfl⟩,
    ⟨fun m => by rw [red_S0 tr (hσ m)]; exact h.sparse.card_S0_le m⟩,
    fun m => by rw [red_S0 tr (hσ m)]; exact h.s0_pos m,
    ⟨fun m hm => h.dim.bounds m hm⟩,
    ⟨h.subg.memLp_two, h.subg.var_pos, h.subg.mgf_le⟩,
    ⟨h.nec.lmin_ge⟩, ?_, ?_⟩
  · refine ⟨fun m => ?_⟩
    have e : (red tr).signal m = fun x => (tr.σ m)⁻¹ * tr.signal m x := by
      funext x
      simp only [TruthSeq.signal, Finset.mul_sum]
      exact Finset.sum_congr rfl fun j _ => by
        show x j * (tr.β m j / tr.σ m) = _
        ring
    rw [red_σ tr (hσ m), one_pow, mul_one, e]
    change evariance (fun x : Fin (tr.p m) → ℝ => (tr.σ m)⁻¹ * tr.signal m x) (tr.Px m) ≤ _
    rw [evariance_mul]
    calc ENNReal.ofReal ((tr.σ m)⁻¹ ^ 2) * evariance (tr.signal m) (tr.Px m)
        ≤ ENNReal.ofReal ((tr.σ m)⁻¹ ^ 2) * ENNReal.ofReal (κbar * tr.σ m ^ 2) :=
          mul_le_mul' le_rfl (h.snr.var_le m)
      _ = ENNReal.ofReal κbar := by
          rw [← ENNReal.ofReal_mul (by positivity)]
          congr 1
          field_simp [(hσ m).ne']
  · refine ⟨fun m J hJ hJc => ?_⟩
    rw [red_S0 tr (hσ m)] at hJ hJc ⊢
    exact h.floor.floor m J hJ hJc

/-! ## The data map -/

lemma postProb_scaleY (hn : n ≠ 0) {c : ℝ} (hc : 0 < c) (a : ℝ) (D : Data n p) (E : DrawEvent p) :
    postProb (scaleY a c D) E = postProb D E := by
  have key := postProb_affineY hn hc a (scaleY a c D) E
  rw [affineY_scaleY hc.ne'] at key
  exact key.symm

lemma exceptional_scaleY {c : ℝ} (hc : 0 < c) (a : ℝ) (D : Data n p) :
    Exceptional (scaleY a c D) ↔ Exceptional D := by
  have key := exceptional_affineY hc a (scaleY a c D)
  rw [affineY_scaleY hc.ne'] at key
  exact key.symm

lemma postModel_scaleY (hn : n ≠ 0) {c : ℝ} (hc : 0 < c) (a : ℝ) (D : Data n p) (S : Finset (Fin p)) :
    postModel (scaleY a c D) S = postModel D S :=
  postProb_scaleY hn hc a D _

lemma pip_scaleY (hn : n ≠ 0) {c : ℝ} (hc : 0 < c) (a : ℝ) (D : Data n p) (j : Fin p) :
    pip (scaleY a c D) j = pip D j :=
  postProb_scaleY hn hc a D _

lemma mpm_scaleY (hn : n ≠ 0) {c : ℝ} (hc : 0 < c) (a : ℝ) (D : Data n p) :
    mpm (scaleY a c D) = mpm D := by
  classical
  unfold mpm
  ext j
  simp only [Finset.mem_filter, Finset.mem_univ, true_and]
  rw [pip_scaleY hn hc]

lemma lossExact_red (tr : TruthSeq) {n : ℕ} (hn : n ≠ 0) (hσ : 0 < tr.σ n) (D : Data n (tr.p n)) :
    lossExact (red tr) n (scaleY (tr.α n) (tr.σ n) D) = lossExact tr n D := by
  have hE := exceptional_scaleY hσ (tr.α n) D
  have e1 := postModel_scaleY hn hσ (tr.α n) D (tr.S0 n)
  have e2 : (red tr).S0 n = tr.S0 n := red_S0 tr hσ
  unfold lossExact
  split_ifs with h1 h2 h2
  · rfl
  · exact absurd (hE.1 h1) h2
  · exact absurd (hE.2 h2) h1
  · exact congrArg (1 - ·) ((congrArg (postModel (scaleY (tr.α n) (tr.σ n) D)) e2).trans e1)

lemma measurable_scaleY (a c : ℝ) : Measurable (scaleY (n := n) (p := p) a c) := by
  unfold scaleY; fun_prop

lemma iidLaw_red_eq (tr : TruthSeq) {n : ℕ} (hσ : 0 < tr.σ n) :
    (tr.iidLaw n).map (scaleY (tr.α n) (tr.σ n)) = (red tr).iidLaw n :=
  iidLaw_affine tr tr.α tr.σ n hσ

/-- **Probabilities transfer** (outer measure): if every data set of `E` is mapped into `E'`, then
`P*(E) ≤ P̃*(E')`. -/
theorem prob_le_red {tr : TruthSeq} {P : ∀ n, Measure (Data n (tr.p n))} (hGL : GaussianLinearModel tr P)
    (n : ℕ) (E : Set (Data n (tr.p n))) (E' : Set (Data n ((red tr).p n)))
    (hE : ∀ D ∈ E, scaleY (tr.α n) (tr.σ n) D ∈ E') :
    P n E ≤ (red tr).iidLaw n E' := by
  rw [hGL.law n, ← iidLaw_red_eq tr (hGL.σ_pos n)]
  calc tr.iidLaw n E ≤ tr.iidLaw n (scaleY (tr.α n) (tr.σ n) ⁻¹' E') := measure_mono hE
    _ ≤ _ := Measure.le_map_apply (measurable_scaleY _ _).aemeasurable _

/-- **Outer expectations transfer**: a measurable majorant for the reduced loss pulls back. -/
theorem outerExpLE_of_red {tr : TruthSeq} {P : ∀ n, Measure (Data n (tr.p n))}
    (hGL : GaussianLinearModel tr P) (n : ℕ) (f : Data n (tr.p n) → ℝ≥0∞)
    (f' : Data n (tr.p n) → ℝ≥0∞) (b : ℝ≥0∞)
    (hf : ∀ D, f D = f' (scaleY (tr.α n) (tr.σ n) D))
    (h : OuterExpLE ((red tr).iidLaw n) f' b) : OuterExpLE (P n) f b := by
  obtain ⟨g, hg, hfg, hint⟩ := h
  refine ⟨fun D => g (scaleY (tr.α n) (tr.σ n) D), hg.comp (measurable_scaleY _ _),
    fun D => (hf D).le.trans (hfg _), ?_⟩
  rw [hGL.law n]
  calc ∫⁻ x, g (scaleY (tr.α n) (tr.σ n) x) ∂(tr.iidLaw n)
      = ∫⁻ y, g y ∂((tr.iidLaw n).map (scaleY (tr.α n) (tr.σ n))) :=
        (lintegral_map hg (measurable_scaleY _ _)).symm
    _ = ∫⁻ y, g y ∂((red tr).iidLaw n) :=
        congrArg (fun μ => ∫⁻ y, g y ∂μ) (iidLaw_red_eq tr (hGL.σ_pos n))
    _ ≤ b := hint

end PD
end TS
end SmcBvs
