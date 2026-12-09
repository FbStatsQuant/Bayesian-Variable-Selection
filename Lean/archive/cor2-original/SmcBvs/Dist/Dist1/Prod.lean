import SmcBvs.Dist.LemmaX.Defs

/-!
# DIST-1, step 0: the data law as a design × noise product (`α = 0`, `σ = 1`)

With zero intercept and unit noise the data law `tr.iidLaw n` is the image of the product law
`(Measure.pi Pₓ) ⊗ N(0, I_n)` under the measurable equivalence `(X, ε) ↦ noiseData X β ε`. Since the map
is a `MeasurableEquiv`, the image measure is computed on **all** sets (not only measurable ones), so
outer-measure statements about `tr.iidLaw n` transfer verbatim to the product space.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory

namespace SmcBvs
namespace D1

variable {n p : ℕ}

/-- `(X, ε) ↦ noiseData X β ε` as a measurable equivalence. -/
def noiseEquiv (β : Fin p → ℝ) : ((Fin n → Fin p → ℝ) × (Fin n → ℝ)) ≃ᵐ Data n p where
  toFun z := noiseData z.1 β z.2
  invFun D := (fun i => (D i).1, fun i => (D i).2 - ∑ j, (D i).1 j * β j)
  left_inv z := by
    obtain ⟨X, ε⟩ := z
    simp [noiseData]
  right_inv D := by
    funext i
    simp [noiseData]
  measurable_toFun := by
    unfold noiseData
    refine measurable_pi_iff.mpr fun i => ?_
    refine Measurable.prodMk ?_ ?_
    · exact (measurable_pi_apply i).comp measurable_fst
    · refine Finset.measurable_sum _ (fun j _ => ?_) |>.add ((measurable_pi_apply i).comp measurable_snd)
      have : Measurable fun z : (Fin n → Fin p → ℝ) × (Fin n → ℝ) => z.1 i j := by fun_prop
      exact this.mul_const _
  measurable_invFun := by
    refine Measurable.prodMk ?_ ?_
    · exact measurable_pi_iff.mpr fun i => measurable_fst.comp (measurable_pi_apply i)
    · refine measurable_pi_iff.mpr fun i => ?_
      refine (measurable_snd.comp (measurable_pi_apply i)).sub ?_
      refine Finset.measurable_sum _ (fun j _ => ?_)
      have : Measurable fun D : Data n p => (D i).1 j := by fun_prop
      exact this.mul_const _

lemma noiseEquiv_apply (β : Fin p → ℝ) (z : (Fin n → Fin p → ℝ) × (Fin n → ℝ)) :
    noiseEquiv β z = noiseData z.1 β z.2 := rfl

/-- The data law under `α = 0`, `σ = 1`: image of design law ⊗ standard Gaussian noise. -/
theorem iidLaw_eq_map (tr : TruthSeq) (n : ℕ) (hα : tr.α n = 0) (hσ : tr.σ n = 1) :
    tr.iidLaw n =
      ((Measure.pi fun _ : Fin n => tr.Px n).prod (stdGaussPi n)).map (noiseEquiv (tr.β n)) := by
  have hrow : tr.rowLaw n = ((tr.Px n).prod (gaussianReal 0 1)).map
      (fun z : (Fin (tr.p n) → ℝ) × ℝ => (z.1, ∑ j, z.1 j * tr.β n j + z.2)) := by
    unfold TruthSeq.rowLaw TruthSeq.trueMean
    rw [hσ, hα]
    simp
  have hmeas : Measurable (fun z : (Fin (tr.p n) → ℝ) × ℝ => (z.1, ∑ j, z.1 j * tr.β n j + z.2)) := by
    refine measurable_fst.prodMk ?_
    refine Finset.measurable_sum _ (fun j _ => ?_) |>.add measurable_snd
    exact ((measurable_pi_apply j).comp measurable_fst).mul_const _
  unfold TruthSeq.iidLaw
  rw [hrow]
  have h1 := Measure.pi_map_pi (μ := fun _ : Fin n => (tr.Px n).prod (gaussianReal 0 1))
    (f := fun _ => fun z : (Fin (tr.p n) → ℝ) × ℝ => (z.1, ∑ j, z.1 j * tr.β n j + z.2))
    (fun _ => hmeas.aemeasurable)
  rw [← h1]
  have h2 := (measurePreserving_arrowProdEquivProdArrow (Fin (tr.p n) → ℝ) ℝ (Fin n)
    (fun _ => tr.Px n) (fun _ => gaussianReal 0 1)).map_eq
  have h3 : (fun (w : Fin n → (Fin (tr.p n) → ℝ) × ℝ) i =>
      (fun z : (Fin (tr.p n) → ℝ) × ℝ => (z.1, ∑ j, z.1 j * tr.β n j + z.2)) (w i)) =
      (noiseEquiv (tr.β n)) ∘ (MeasurableEquiv.arrowProdEquivProdArrow (Fin (tr.p n) → ℝ) ℝ (Fin n)) := by
    funext w i
    simp [noiseEquiv_apply, noiseData, MeasurableEquiv.arrowProdEquivProdArrow,
      Equiv.arrowProdEquivProdArrow]
  rw [h3, ← Measure.map_map (noiseEquiv (tr.β n)).measurable
    (MeasurableEquiv.arrowProdEquivProdArrow (Fin (tr.p n) → ℝ) ℝ (Fin n)).measurable, h2]
  rfl

/-- The data law of any set (measurable or not) is the product law of its preimage. -/
theorem iidLaw_apply (tr : TruthSeq) (n : ℕ) (hα : tr.α n = 0) (hσ : tr.σ n = 1)
    (E : Set (Data n (tr.p n))) :
    tr.iidLaw n E =
      ((Measure.pi fun _ : Fin n => tr.Px n).prod (stdGaussPi n)) (noiseEquiv (tr.β n) ⁻¹' E) := by
  rw [iidLaw_eq_map tr n hα hσ, MeasurableEquiv.map_apply]

end D1
end SmcBvs
