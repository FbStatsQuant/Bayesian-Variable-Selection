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

/-- `‖P_T u‖²` where `P_T` is the orthogonal projection onto `col A`, as `‖u‖² − min_φ ‖u − Aφ‖²`. -/
def projSq {κ : Type*} [Fintype κ] (A : Matrix (Fin n) κ ℝ) (u : Fin n → ℝ) : ℝ :=
  u ⬝ᵥ u - ⨅ φ : κ → ℝ, (u - A *ᵥ φ) ⬝ᵥ (u - A *ᵥ φ)

/-- `L_S = μ_cᵀ(I − M_S)μ_c = Q_S(μ_c)` (X.md l.17 "`L_{S₀} ≤ ρ′`"; `‖(I−M_S)μ_c‖² ≤ L_S`), `μ_c = μ`. -/
def Lpop (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (S : Finset (Fin p)) : ℝ :=
  Qscore n (Aof (DX X) S) (muVec (DX X) β)

/-- `x_k = k(log p + 1) + t + 1` (X.md l.107). -/
def xk (p : ℕ) (t : ℝ) (k : ℕ) : ℝ := k * (Real.log p + 1) + t + 1

/-! ### `projSq` is the quadratic form of the column projection -/

theorem projSq_eq {κ : Type*} [Fintype κ] (A : Matrix (Fin n) κ ℝ) (u : Fin n → ℝ) :
    projSq A u = u ⬝ᵥ colProj A *ᵥ u := by
  unfold projSq
  have h : (⨅ φ : κ → ℝ, (u - A *ᵥ φ) ⬝ᵥ (u - A *ᵥ φ))
      = (u - colProj A *ᵥ u) ⬝ᵥ (u - colProj A *ᵥ u) := by
    apply le_antisymm
    · obtain ⟨θ, hθ⟩ := colProj_mulVec_mem A u
      calc (⨅ φ : κ → ℝ, (u - A *ᵥ φ) ⬝ᵥ (u - A *ᵥ φ))
          ≤ (u - A *ᵥ θ) ⬝ᵥ (u - A *ᵥ θ) :=
            ciInf_le ⟨0, by rintro _ ⟨φ, rfl⟩; exact dot_self_nonneg' _⟩ θ
        _ = (u - colProj A *ᵥ u) ⬝ᵥ (u - colProj A *ᵥ u) := by rw [← hθ]
    · exact le_ciInf fun φ => colProj_least_squares A u φ
  rw [h]
  have h1 := dot_self_split A u
  have h2 := dot_colProj A u
  linarith

/-- (F2): `P(‖P_A ε‖² ≥ 2 d log 2 + 4x) ≤ e^{−x}` with `d = #columns`. -/
theorem projSq_tail {κ : Type*} [Fintype κ] (A : Matrix (Fin n) κ ℝ) {x : ℝ} (hx : 0 ≤ x) :
    stdGaussPi n {ε | 2 * (Fintype.card κ : ℝ) * Real.log 2 + 4 * x ≤ projSq A ε}
      ≤ ENNReal.ofReal (Real.exp (-x)) := by
  obtain ⟨r, htr, hr⟩ := colProj_trace_eq_rank A
  have hX := chiSqMgf_proj (colProj_isHermitian A) (colProj_idem A) htr
  have hle : ChiSqMgfLe (fun z => z ⬝ᵥ colProj A *ᵥ z) (stdGaussPi n) r :=
    hX.toLe (ae_of_all _ fun z => by rw [dot_colProj]; exact dot_self_nonneg' _)
  have := lem_chi_a hle hr hx
  simpa only [projSq_eq] using this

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
/-! ### (F3) on `εᵀ(I − M_S)μ` -/

section F3

variable {κ : Type*} [Fintype κ] [DecidableEq κ]

theorem oneSub_apply (A : Matrix (Fin n) κ ℝ) (Y : Fin n → ℝ) :
    (1 - Msmooth n A) *ᵥ Y = Y - A *ᵥ slabMean n A Y := by
  unfold Msmooth slabMean
  rw [Matrix.sub_mulVec, Matrix.one_mulVec, Matrix.smul_mulVec, Matrix.mulVec_smul,
    Matrix.mulVec_mulVec, Matrix.mulVec_mulVec]

/-- `‖(I − M_S) Y‖² ≤ Y ᵀ(I − M_S) Y = Q_S(Y)` (X.md l.112: `0 ⪯ I − M_S ⪯ I`). -/
theorem oneSub_sq_le (hn : 1 ≤ n) (A : Matrix (Fin n) κ ℝ) (Y : Fin n → ℝ) :
    ((1 - Msmooth n A) *ᵥ Y) ⬝ᵥ ((1 - Msmooth n A) *ᵥ Y) ≤ Qscore n A Y := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  rw [oneSub_apply]
  have h := Qscore_eq_J_at_min hn A Y
  have hq : 0 ≤ (slabMean n A Y ⬝ᵥ (Aᵀ * A + 1) *ᵥ slabMean n A Y) / n := by
    rw [quad_G1]
    exact div_nonneg (add_nonneg (dot_self_nonneg'' _) (dot_self_nonneg'' _)) hn'.le
  linarith

/-- (F3): for `a = (I − M_S) Y` with `‖a‖² ≤ L`: `P(|aᵀε| > √(2 x₀ L)) ≤ 2e^{−x₀}`. -/
theorem tail_N3 (hn : 1 ≤ n) (A : Matrix (Fin n) κ ℝ) (Y : Fin n → ℝ) {x0 : ℝ} (hx0 : 0 ≤ x0)
    {L : ℝ} (hL : Qscore n A Y ≤ L) :
    stdGaussPi n {ε | ¬ |ε ⬝ᵥ ((1 - Msmooth n A) *ᵥ Y)| ≤ Real.sqrt (2 * x0 * L)}
      ≤ ENNReal.ofReal (2 * Real.exp (-x0)) := by
  set a : Fin n → ℝ := (1 - Msmooth n A) *ᵥ Y with ha
  have haL : a ⬝ᵥ a ≤ L := (oneSub_sq_le hn A Y).trans hL
  set s : ℝ := Real.sqrt (a ⬝ᵥ a) with hs
  have hs2 : s ^ 2 = a ⬝ᵥ a := Real.sq_sqrt (dot_self_nonneg' a)
  have hmeas : Measurable (fun z : Fin n → ℝ => a ⬝ᵥ z) := by
    unfold dotProduct; fun_prop
  have hsub : {ε : Fin n → ℝ | ¬ |ε ⬝ᵥ a| ≤ Real.sqrt (2 * x0 * L)}
      ⊆ (fun z => a ⬝ᵥ z) ⁻¹' {x | s * Real.sqrt (2 * x0) < |x|} := by
    intro ε hε
    simp only [Set.mem_setOf_eq, not_le] at hε
    simp only [Set.mem_preimage, Set.mem_setOf_eq]
    rw [dotProduct_comm] at hε
    have : s * Real.sqrt (2 * x0) ≤ Real.sqrt (2 * x0 * L) := by
      rw [hs, ← Real.sqrt_mul (dot_self_nonneg' a)]
      exact Real.sqrt_le_sqrt (by nlinarith)
    linarith
  have hnn : NNReal.mk (a ⬝ᵥ a) (dotProduct_self_nonneg' a) = NNReal.mk (s ^ 2) (sq_nonneg s) := by
    ext; simp [hs2]
  calc stdGaussPi n _ ≤ stdGaussPi n ((fun z => a ⬝ᵥ z) ⁻¹' {x | s * Real.sqrt (2 * x0) < |x|}) :=
        measure_mono hsub
    _ ≤ (stdGaussPi n).map (fun z => a ⬝ᵥ z) {x | s * Real.sqrt (2 * x0) < |x|} :=
        Measure.le_map_apply hmeas.aemeasurable _
    _ = gaussianReal 0 (NNReal.mk (s ^ 2) (sq_nonneg s)) {x | s * Real.sqrt (2 * x0) < |x|} := by
        rw [stdGaussPi_map_dotProduct, hnn]
    _ ≤ ENNReal.ofReal (2 * Real.exp (-x0)) :=
        gaussianReal_abs_gt_le_sigma_of_nonneg (Real.sqrt_nonneg _) hx0

end F3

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
/-! ### Consequences of `Setting` used throughout -/

section SettingFacts

variable {P : Par} {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {t : ℝ}

theorem Setting.exp8_le (h : Setting P n p X β t) : Real.exp 8 ≤ n := (P.n0_spec h.n0_le).1

theorem Setting.nine_le (h : Setting P n p X β t) : 9 ≤ n := by
  have h1 := Real.add_one_le_exp (8 : ℝ)
  have h2 : (9 : ℝ) ≤ n := by linarith [h.exp8_le]
  exact_mod_cast h2

theorem Setting.log_ge (h : Setting P n p X β t) : 8 ≤ Real.log n := by
  have hn : (0 : ℝ) < n := by exact_mod_cast (by have := h.nine_le; omega : 0 < n)
  rw [Real.le_log_iff_exp_le hn]
  exact h.exp8_le

theorem Setting.t_ge_log (h : Setting P n p X β t) : 16 * Real.log n ≤ t := by
  have h1 := P.M0_ge
  have h2 := h.log_ge
  nlinarith [h.t_lo]

theorem Setting.t_ge (h : Setting P n p X β t) : 128 ≤ t := by
  have := h.t_ge_log
  have := h.log_ge
  linarith

theorem Setting.log_p_le (h : Setting P n p X β t) : Real.log p ≤ P.A * Real.log n := by
  have hp : (0 : ℝ) < p := by exact_mod_cast (by have := h.two_le_p; omega : 0 < p)
  have hn : (0 : ℝ) < n := by exact_mod_cast (by have := h.nine_le; omega : 0 < n)
  have := Real.log_le_log hp h.p_le
  rwa [Real.log_rpow hn] at this

end SettingFacts

end SmcBvs.LX
