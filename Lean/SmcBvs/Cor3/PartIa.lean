import SmcBvs.Cor3.Hellinger
import SmcBvs.Dist.Dist1.Numeric
import SmcBvs.ThmM.Proof

/-! # Corollary 3 (I-a): coefficient and variance consistency -/

noncomputable section
open scoped BigOperators
open MeasureTheory Filter

namespace SmcBvs.Cor3

/-- On the probability-one event of Theorem 3, A5:ID bounds the posterior mass of
coefficient or variance errors by the posterior mass outside a fixed Hellinger ball. -/
theorem coef_Ia (k : ℕ) {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ))
    (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (hA8a : FixedCandA8a k Q P Z) :
    ∃ Ω0 : Set Ω, MeasurableSet Ω0 ∧ P Ω0 = 1 ∧ ∀ ω ∈ Ω0,
      (∀ᶠ n : ℕ in Filter.atTop, ¬ Exceptional (prefixData Z n ω)) ∧
      ∀ ε : ℝ, 0 < ε →
        Filter.Tendsto
          (fun n : ℕ => postProb (prefixData Z n ω)
            (fun S θ v => ε < euclidNorm (fun j => betaOrig (prefixData Z n ω) S θ j - betaC Q j) ∨
              ε < |sigma2Orig (prefixData Z n ω) v - sigma2C Q|))
          Filter.atTop (nhds 0) := by
  obtain ⟨Ω0, hmeas, hfull, hΩ0⟩ := (thm_mis k Q P Z hA8a).2.1
  refine ⟨Ω0, hmeas, hfull, ?_⟩
  intro ω hω
  obtain ⟨hreg, hhell, _⟩ := hΩ0 ω hω
  refine ⟨hreg, ?_⟩
  intro ε hε
  obtain ⟨η, hη, hID⟩ := lemma_A5_ID Q (ThmM.PopA8.of_A8a k Q P Z hA8a) ε hε
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds (hhell η hη)
    (Eventually.of_forall fun n => ThmM.postProb_nonneg _ _) ?_
  filter_upwards [hreg, eventually_ge_atTop (2 : ℕ)] with n hregn hn
  let D := prefixData Z n ω
  have hy : ¬ IsConstVec (yraw D) := fun hc => hregn (Or.inr hc)
  have hsy : 0 < sy D := D1.ssd_pos_of_not_const hn hy
  apply D1.postProb_mono D
  intro S θ v hv hbad
  let b := betaOrig D S θ
  let a := ybar D - ∑ j, xbar D j * b j
  have hmean : fittedMean D S θ = fun x => a + ∑ j, x j * b j := by
    funext x
    simp only [fittedMean, a, b, sub_mul, Finset.sum_sub_distrib]
    ring
  have hvOrig : 0 < sigma2Orig D v := mul_pos (pow_pos hsy 2) hv
  apply lt_of_not_ge
  intro hd
  change dH_mis Q D S θ v ≤ η at hd
  rw [dH_mis, hmean] at hd
  obtain ⟨hb, hvar⟩ := hID a b (sigma2Orig D v) hvOrig hd
  exact hbad.elim (not_lt_of_ge hb) (not_lt_of_ge hvar)

end SmcBvs.Cor3
