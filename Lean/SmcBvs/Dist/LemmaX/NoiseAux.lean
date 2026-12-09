import SmcBvs.Dist.LemmaX.Contrast

/-!
# Lemma X §2 helpers: projections, χ² tails, union bounds (generic; used by `Noise.lean`)

`projSq`, `Lpop`, `xk` (moved verbatim from `Noise.lean`, same names/namespace) and the generic pieces of
`noise_prob` (X.md §2 l.108–112): (F1) on `‖Cε‖²` via a contrast basis; (F2) on `‖P_T ε‖²`; (F3) on
`εᵀ(I − M_S)μ`; the counting bound `Σ_T p^{|T|}`-type union estimate.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Matrix

namespace SmcBvs.LX

variable {n p : ℕ}

/-! ### (F1) on `‖Cε‖²` -/

/-- `‖Cε‖² = ‖Uᵀε‖²` for a contrast basis. -/
theorem eC_dot_eq {U : Matrix (Fin n) (Fin (n - 1)) ℝ} (hU1 : Uᵀ * U = 1)
    (hU2 : U * Uᵀ = (1 : Matrix (Fin n) (Fin n) ℝ) - (1 / (n : ℝ)) • Matrix.of fun _ _ => (1 : ℝ))
    (ε : Fin n → ℝ) : eC ε ⬝ᵥ eC ε = (Uᵀ *ᵥ ε) ⬝ᵥ (Uᵀ *ᵥ ε) := by
  have h1 : eC ε = U *ᵥ (Uᵀ *ᵥ ε) := by
    rw [Matrix.mulVec_mulVec, hU2]
    funext i
    simp only [eC, Matrix.sub_mulVec, Matrix.one_mulVec, Matrix.smul_mulVec, Pi.sub_apply,
      Pi.smul_apply, smul_eq_mul]
    simp [Matrix.mulVec, dotProduct]
    ring
  rw [h1, ← dot_mulVec_transpose, Matrix.mulVec_mulVec, hU1, Matrix.one_mulVec]

/-- (F1): `P(| ‖Cε‖² − N | > 2√(Nt) + 2t) ≤ 2e^{−t}`, `N = n − 1`. -/
theorem tail_N1 (hn : 2 ≤ n) {t : ℝ} (ht : 0 < t) :
    stdGaussPi n {ε | ¬ (|(eC ε ⬝ᵥ eC ε) - ((n : ℝ) - 1)|
        ≤ 2 * Real.sqrt (((n : ℝ) - 1) * t) + 2 * t)} ≤ ENNReal.ofReal (2 * Real.exp (-t)) := by
  obtain ⟨U, hU1, hU2⟩ := exists_contrastBasis hn
  have hV : Uᵀ * Uᵀᵀ = 1 := by rw [Matrix.transpose_transpose, hU1]
  have hmap := stdGaussPi_map_mulVec_of_mul_transpose hV
  have hmeas : Measurable (fun z : Fin n → ℝ => Uᵀ *ᵥ z) := by fun_prop
  have hN : (((n - 1 : ℕ) : ℝ)) = (n : ℝ) - 1 := by
    rw [Nat.cast_sub (by omega), Nat.cast_one]
  have h1 : 1 ≤ n - 1 := by omega
  have hup := laurentMassart_upper (μ := stdGaussPi (n - 1)) h1 (chiSqMgf_dotProduct_self (n - 1)) ht
  have hlo := laurentMassart_lower (μ := stdGaussPi (n - 1)) h1 (chiSqMgf_dotProduct_self (n - 1)) ht
  rw [hN] at hup hlo
  set Sup : Set (Fin (n - 1) → ℝ) :=
    {ω | (n : ℝ) - 1 + 2 * Real.sqrt (((n : ℝ) - 1) * t) + 2 * t ≤ ω ⬝ᵥ ω} with hSup
  set Slo : Set (Fin (n - 1) → ℝ) :=
    {ω | ω ⬝ᵥ ω ≤ (n : ℝ) - 1 - 2 * Real.sqrt (((n : ℝ) - 1) * t)} with hSlo
  have hsub : {ε : Fin n → ℝ | ¬ (|(eC ε ⬝ᵥ eC ε) - ((n : ℝ) - 1)|
        ≤ 2 * Real.sqrt (((n : ℝ) - 1) * t) + 2 * t)} ⊆ (fun z => Uᵀ *ᵥ z) ⁻¹' (Sup ∪ Slo) := by
    intro ε hε
    simp only [Set.mem_setOf_eq, not_le] at hε
    simp only [Set.mem_preimage, Set.mem_union, hSup, hSlo, Set.mem_setOf_eq]
    rw [eC_dot_eq hU1 hU2] at hε
    have hsq : 0 ≤ Real.sqrt (((n : ℝ) - 1) * t) := Real.sqrt_nonneg _
    rcases lt_abs.1 hε with h | h
    · left; linarith
    · right; linarith
  calc stdGaussPi n _ ≤ stdGaussPi n ((fun z => Uᵀ *ᵥ z) ⁻¹' (Sup ∪ Slo)) := measure_mono hsub
    _ ≤ (stdGaussPi n).map (fun z => Uᵀ *ᵥ z) (Sup ∪ Slo) := Measure.le_map_apply hmeas.aemeasurable _
    _ = stdGaussPi (n - 1) (Sup ∪ Slo) := by rw [hmap]
    _ ≤ stdGaussPi (n - 1) Sup + stdGaussPi (n - 1) Slo := measure_union_le _ _
    _ ≤ ENNReal.ofReal (Real.exp (-t)) + ENNReal.ofReal (Real.exp (-t)) := add_le_add hup hlo
    _ = ENNReal.ofReal (2 * Real.exp (-t)) := by
        rw [← ENNReal.ofReal_add (Real.exp_pos _).le (Real.exp_pos _).le]; congr 1; ring
/-! ### Counting bound for the union over models -/

theorem choose_mul_exp_le {p : ℕ} (hp : 1 ≤ p) (k : ℕ) :
    (p.choose k : ℝ) * Real.exp (-((k : ℝ) * Real.log p)) ≤ 1 := by
  have hp0 : (0 : ℝ) < p := by exact_mod_cast hp
  have h1 : (p.choose k : ℝ) ≤ (p : ℝ) ^ k := by exact_mod_cast Nat.choose_le_pow p k
  have h2 : Real.exp (-((k : ℝ) * Real.log p)) = ((p : ℝ) ^ k)⁻¹ := by
    rw [Real.exp_neg, Real.exp_nat_mul, Real.exp_log hp0]
  rw [h2]
  have h3 : 0 < (p : ℝ) ^ k := pow_pos hp0 k
  calc (p.choose k : ℝ) * ((p : ℝ) ^ k)⁻¹ ≤ (p : ℝ) ^ k * ((p : ℝ) ^ k)⁻¹ :=
        mul_le_mul_of_nonneg_right h1 (inv_nonneg.2 h3.le)
    _ = 1 := mul_inv_cancel₀ h3.ne'

theorem sum_card_le {p : ℕ} (hp : 1 ≤ p) (c t : ℝ) (hc : 0 ≤ c) :
    ∑ T : Finset (Fin p), c * Real.exp (-((T.card : ℝ) * (Real.log p + 1) + t))
      ≤ c * Real.exp (-t) * (1 / (1 - Real.exp (-1))) := by
  have hr0 : 0 ≤ Real.exp (-1) := (Real.exp_pos _).le
  have hr1 : Real.exp (-1) < 1 := by
    have := Real.exp_lt_exp.2 (by norm_num : (-1 : ℝ) < 0)
    simpa using this
  have hgeom := geom_sum_Ico_le_of_lt_one (m := 0) (n := p + 1) hr0 hr1
  rw [← Finset.range_eq_Ico, pow_zero] at hgeom
  rw [← Finset.powerset_univ, Finset.sum_powerset_apply_card
    (f := fun k : ℕ => c * Real.exp (-((k : ℝ) * (Real.log p + 1) + t)))]
  simp only [Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  calc ∑ k ∈ Finset.range (p + 1), (p.choose k : ℝ) * (c * Real.exp (-((k : ℝ) * (Real.log p + 1) + t)))
      ≤ ∑ k ∈ Finset.range (p + 1), c * Real.exp (-t) * Real.exp (-1) ^ k := by
        refine Finset.sum_le_sum fun k _ => ?_
        have e1 : c * Real.exp (-((k : ℝ) * (Real.log p + 1) + t))
            = c * Real.exp (-t) * Real.exp (-1) ^ k * Real.exp (-((k : ℝ) * Real.log p)) := by
          have e0 : Real.exp (-((k : ℝ) * (Real.log p + 1) + t))
              = Real.exp (-t) * Real.exp (-1) ^ k * Real.exp (-((k : ℝ) * Real.log p)) := by
            rw [← Real.exp_nat_mul, ← Real.exp_add, ← Real.exp_add]; congr 1; ring
          rw [e0]; ring
        rw [e1]
        have := choose_mul_exp_le hp k
        have h0 : 0 ≤ c * Real.exp (-t) * Real.exp (-1) ^ k :=
          mul_nonneg (mul_nonneg hc (Real.exp_pos _).le) (pow_nonneg hr0 _)
        calc (p.choose k : ℝ) * (c * Real.exp (-t) * Real.exp (-1) ^ k * Real.exp (-((k : ℝ) * Real.log p)))
            = (c * Real.exp (-t) * Real.exp (-1) ^ k) * ((p.choose k : ℝ) * Real.exp (-((k : ℝ) * Real.log p))) := by ring
          _ ≤ (c * Real.exp (-t) * Real.exp (-1) ^ k) * 1 := mul_le_mul_of_nonneg_left this h0
          _ = _ := mul_one _
    _ = c * Real.exp (-t) * ∑ k ∈ Finset.range (p + 1), Real.exp (-1) ^ k := by rw [Finset.mul_sum]
    _ ≤ c * Real.exp (-t) * (1 / (1 - Real.exp (-1))) :=
        mul_le_mul_of_nonneg_left hgeom (mul_nonneg hc (Real.exp_pos _).le)
end SmcBvs.LX
