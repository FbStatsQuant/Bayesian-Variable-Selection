import Mathlib

/-!
# Data sets, sample moments, retained columns, standardisation

Paper §2 (`sec:model-data`) and §3 (`sec:theory-setting`, "Exceptional data sets").

A data set `D : Data n p` is `n` rows `(x_i, y_i)` with `x_i ∈ ℝ^p` (the raw design row, `p` = number of
predictors before any column is removed, the paper's `p_raw`) and `y_i ∈ ℝ` (the raw response).

* sample means and sample standard deviations use divisor `n - 1` (paper eq. `standardise`);
* a column is *retained* iff it is not constant in the sample;
* the standardised design `X := P⊥ Xʳ D_X⁻¹` and response `y := P⊥ yʳ / s_y` (eq. `standardise`).
-/

noncomputable section
open scoped BigOperators
open Finset

namespace SmcBvs

/-- A data set: `n` rows, each a raw predictor vector in `ℝ^p` and a raw response. -/
abbrev Data (n p : ℕ) := Fin n → (Fin p → ℝ) × ℝ

variable {n p : ℕ}

/-- Column `j` of the raw design `Xʳ`. -/
def xcol (D : Data n p) (j : Fin p) : Fin n → ℝ := fun i => (D i).1 j

/-- The raw response vector `yʳ`. -/
def yraw (D : Data n p) : Fin n → ℝ := fun i => (D i).2

/-- Sample mean `n⁻¹ ∑ᵢ uᵢ`. -/
def smean (u : Fin n → ℝ) : ℝ := (∑ i, u i) / n

/-- Sample standard deviation with divisor `n - 1` (paper eq. `standardise`). -/
def ssd (u : Fin n → ℝ) : ℝ := Real.sqrt ((∑ i, (u i - smean u) ^ 2) / ((n : ℝ) - 1))

/-- `u` is constant in the sample. -/
def IsConstVec (u : Fin n → ℝ) : Prop := ∀ i k, u i = u k

open Classical in
/-- The retained columns: those that are not constant in the sample (paper §2: "A predictor that is
constant in the sample ... is removed before anything else"). Indices keep their original order. -/
def retained (D : Data n p) : Finset (Fin p) := univ.filter fun j => ¬ IsConstVec (xcol D j)

/-- `p_ret`, the number of retained predictors. -/
def pret (D : Data n p) : ℕ := (retained D).card

/-- Exceptional data sets (paper §3, "Exceptional data sets"): fewer than two non-constant columns, or a
constant response. Every probability statement counts these data sets as failures. -/
def Exceptional (D : Data n p) : Prop := pret D < 2 ∨ IsConstVec (yraw D)

/-- Sample mean `x̄ʳ_j` of raw column `j`. -/
def xbar (D : Data n p) (j : Fin p) : ℝ := smean (xcol D j)

/-- Sample mean `ȳʳ` of the raw response. -/
def ybar (D : Data n p) : ℝ := smean (yraw D)

/-- Sample standard deviation `d_j` of raw column `j` (divisor `n - 1`). -/
def dcol (D : Data n p) (j : Fin p) : ℝ := ssd (xcol D j)

/-- Sample standard deviation `s_y` of the raw response (divisor `n - 1`). -/
def sy (D : Data n p) : ℝ := ssd (yraw D)

/-- The standardised design `X = P⊥ Xʳ D_X⁻¹`, entry `(i, j)` (used only for retained `j`). -/
def Xstd (D : Data n p) (i : Fin n) (j : Fin p) : ℝ := (xcol D j i - xbar D j) / dcol D j

/-- The standardised response `y = P⊥ yʳ / s_y`. -/
def ystd (D : Data n p) (i : Fin n) : ℝ := (yraw D i - ybar D) / sy D

end SmcBvs
