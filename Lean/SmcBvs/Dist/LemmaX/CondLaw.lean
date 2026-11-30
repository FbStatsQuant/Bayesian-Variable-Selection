import SmcBvs.Dist.LemmaX.Noise

/-!
# Lemma X: conditional laws of the posterior (X.md §6 inputs; Neon CP2b M1)

Per-model slices of the posterior numerator, and the two conditional laws used by the good-model step (§6):
* `v | S, y ∼ IG(ν, b_S)`, `b_S = b₀ + Q_S/2` (already proved: `cond_law_integral`); its tail (F1) is
  `igMeasure_tail` (below), i.e. `b_S / v ∼ Gamma(ν, 1)` (X.md l.133: "Given `(S, y)`, `β_S/v ∼ Gamma(ν, 1)`");
* `θ | v, S, y ∼ N(m_S, n v H_S^{-1})`, `m_S = slabMean`, so `A(θ − m_S) ∼ N(0, v M_S)` and
  `‖A(θ − m_S)‖²/v` is stochastically at most `χ²_{rank M_S}` (X.md l.135); `cond_theta` is its (F2) tail.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory Matrix

namespace SmcBvs.LX

variable {n p : ℕ}

open Classical in
/-- The slice of the posterior numerator at the model `S`: `∫_{v>0}∫_θ 1_E · joint` (so that
`postNum D E = ∑_{S ∈ Ω} modelMass D S E`, by `rfl`). -/
def modelMass (D : Data n p) (S : Finset (Fin p)) (E : DrawEvent p) : ℝ≥0∞ :=
  ∫⁻ v in Set.Ioi (0 : ℝ), ∫⁻ θ : S → ℝ, if E S θ v then ENNReal.ofReal (joint D S θ v) else 0

theorem postNum_eq_sum (D : Data n p) (E : DrawEvent p) :
    postNum D E = ∑ S ∈ Omega D, modelMass D S E := rfl

/-- **Tail of the conditional law of `v`** (F1; X.md l.133): with `β/v ∼ Gamma(ν, 1)`,
`IG(ν, β)(β/v ≥ ν + √(2νt) + t  or  β/v ≤ ν − √(2νt)) ≤ 2e^{−t}`. (Push forward `gammaMeasure` by `g ↦ β/g`;
`gammaMeasure_upper`, `gammaMeasure_lower`.) **Sorry.** -/
theorem igMeasure_tail {ν β t : ℝ} (hν : 0 < ν) (hβ : 0 < β) (ht : 0 < t) :
    igMeasure ν β {v | ν + Real.sqrt (2 * ν * t) + t ≤ β / v ∨ β / v ≤ ν - Real.sqrt (2 * ν * t)}
      ≤ ENNReal.ofReal (2 * Real.exp (-t)) := by
  sorry

/-- **Conditional Gaussian law of `θ` given `(S, v, y)`** (Neon CP2b M1; X.md l.135), tail form:
`slab·IG·lik` is, in `θ`, proportional to `N(m_S, n v H_S^{-1})` (`Qscore_eq_J_at_min`-type completion of the
square, `slabMean = m_S`); hence `A(θ − m_S) ∼ N(0, v M_S)` and by (F2) [`lem_chi_a`, `chiSqMgf_proj`, rank
`M_S ≤ |S|`] the set `{‖A(θ − m_S)‖² > v(2|S| log 2 + 4t)}` has conditional mass `≤ e^{−t}`. **Sorry.** -/
theorem cond_theta (hn : 1 ≤ n) (D : Data n p) (S : Finset (Fin p)) {v t : ℝ} (hv : 0 < v) (ht : 0 ≤ t) :
    (∫⁻ θ : S → ℝ,
        if v * (2 * S.card * Real.log 2 + 4 * t) <
            (Aof D S *ᵥ (θ - slabMean n (Aof D S) (ystd D))) ⬝ᵥ
              (Aof D S *ᵥ (θ - slabMean n (Aof D S) (ystd D)))
          then ENNReal.ofReal (joint D S θ v) else 0)
      ≤ ENNReal.ofReal (Real.exp (-t)) * ∫⁻ θ : S → ℝ, ENNReal.ofReal (joint D S θ v) := by
  sorry

end SmcBvs.LX
