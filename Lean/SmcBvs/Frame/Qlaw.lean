import SmcBvs.Dist.LemmaX.NoiseAux2
import SmcBvs.Dist.LemmaX.Retained
import SmcBvs.Probability.Gaussian

/-!
# R0/R1 shared frame: conditional response law `Q_{S,θ,v}` on centered vectors
-/

noncomputable section
open scoped ENNReal
open MeasureTheory Matrix

namespace SmcBvs.Frame

variable {n p : ℕ}

/-- `Q_{S,θ,v}(Gy)` on centered vectors: law of `X_S θ + √v · e_c(z)` under `z ~ N(0, I_n)`. -/
def Qlaw (X : Fin n → Fin p → ℝ) (S : Finset (Fin p)) (θ : S → ℝ) (v : ℝ)
    (Gy : Set (Fin n → ℝ)) : ℝ≥0∞ :=
  stdGaussPi n {z | Aof (DX X) S *ᵥ θ + Real.sqrt v • LX.eC z ∈ Gy}

lemma Qlaw_le_one (X : Fin n → Fin p → ℝ) (S : Finset (Fin p)) (θ : S → ℝ) (v : ℝ)
    (Gy : Set (Fin n → ℝ)) : Qlaw X S θ v Gy ≤ 1 := by
  unfold Qlaw
  calc stdGaussPi n _ ≤ stdGaussPi n Set.univ := measure_mono (Set.subset_univ _)
    _ = 1 := measure_univ

end SmcBvs.Frame
