import SmcBvs.Dist.LemmaX.P1
import SmcBvs.Dist.LemmaX.ModelMass

/-!
# Lemma X: the Gaussian factorisation of `slabG · likG`

`slabG_mul_likG_eq`: the pointwise Gaussian form in `θ` used by Theorem 3 (`ThmM/PostP`). (The conditional-law
tails of the old Theorem 1 route, `igMeasure_tail` and `cond_theta`, were removed, p1b-thm12 DEL-A.)
-/

set_option linter.unusedSectionVars false

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory Matrix

namespace SmcBvs.LX

variable {n p : ℕ}

section Generic
variable {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq κ] [DecidableEq ι]

/-- Pointwise Gaussian form of `slabG · likG` in `θ` (the factorisation inside `lem_slab_lintegral`). -/
lemma slabG_mul_likG_eq {n : ℕ} (hn : 1 ≤ n) (A : Matrix ι κ ℝ) (Y : ι → ℝ) {v : ℝ} (hv : 0 < v)
    (θ : κ → ℝ) :
    slabG n A v θ * likG A Y v θ =
      ((2 * Real.pi) ^ (-(Fintype.card κ : ℝ) / 2) * Real.sqrt (Aᵀ * A + 1).det
        * ((n : ℝ) * v) ^ (-(Fintype.card κ : ℝ) / 2)
        * (2 * Real.pi * v) ^ (-(Fintype.card ι : ℝ) / 2) * Real.exp (-(Qscore n A Y) / (2 * v)))
      * Real.exp (-((θ - slabMean n A Y) ⬝ᵥ ((1 / ((n : ℝ) * v)) • Hmat n A) *ᵥ (θ - slabMean n A Y) / 2)) := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  set N : ℝ := (n : ℝ) * v with hNdef
  have hN : 0 < N := mul_pos hn' hv
  set m := slabMean n A Y with hm
  set H := Hmat n A with hH
  have hJ := J_eq_Qscore_add hn A Y θ
  set q := (θ - m) ⬝ᵥ H *ᵥ (θ - m) with hq
  have hBq : (θ - m) ⬝ᵥ ((1 / N) • H) *ᵥ (θ - m) = q / N := by
    rw [smul_mulVec, dotProduct_smul, smul_eq_mul]; field_simp; exact hq.symm
  unfold slabG likG
  rw [hBq]
  set t := θ ⬝ᵥ (Aᵀ * A + 1) *ᵥ θ with ht
  set r := (Y - A *ᵥ θ) ⬝ᵥ (Y - A *ᵥ θ) with hr
  have hr' : r = Qscore n A Y + q / n - t / n := by
    have : r + t / n = Qscore n A Y + q / n := hJ
    linarith
  have hexp : Real.exp (-t / (2 * n * v)) * Real.exp (-r / (2 * v))
      = Real.exp (-(Qscore n A Y) / (2 * v)) * Real.exp (-(q / N / 2)) := by
    rw [← Real.exp_add, ← Real.exp_add]
    congr 1
    rw [hr', hNdef]
    field_simp
    ring
  calc _ = (2 * Real.pi) ^ (-(Fintype.card κ : ℝ) / 2) * Real.sqrt (Aᵀ * A + 1).det
        * ((n : ℝ) * v) ^ (-(Fintype.card κ : ℝ) / 2)
        * (2 * Real.pi * v) ^ (-(Fintype.card ι : ℝ) / 2)
        * (Real.exp (-t / (2 * n * v)) * Real.exp (-r / (2 * v))) := by ring
    _ = _ := by rw [hexp]; ring

end Generic

end SmcBvs.LX
