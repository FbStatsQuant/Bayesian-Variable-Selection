import SmcBvs.Cor3.Statement
import SmcBvs.Cor2.NonVacuity
import SmcBvs.Cor2.Proof
import SmcBvs.ThmS.Consts

/-!
# Corollary 3 (`cor:coef`): non-vacuity witnesses (`Lean/CP1_cor3.md` §3)

The hypotheses of the six mains of `Cor3/Proof.lean` are jointly satisfiable, by laws where the conclusions say
something real.

**Part I** (`cor_coef_Ia`, `cor_coef_Ib`): `k = 2`, `Ω = ℕ → (Fin 2 → ℝ) × ℝ`, `P = Q^ℕ` (`Measure.infinitePi`),
`Z i ω = ω i`. The row law `Q = lawK κ` is the law of `((r₁, r₂), κ r₁ + r₃)` with `r₁, r₂, r₃` i.i.d. Rademacher
(uniform on the eight sign patterns, a finite sum of Dirac masses, so every integral is an explicit eight-term sum).
* **W-P1-NONNULL** (`cor3_w_p1_nonnull`, `κ = 1`): `y = x₁ + e`. A8(a) and A8(b) hold, `β^𝒞 = (1, 0)`, `α_𝒞 = 0`,
  `σ_𝒞² = 1`, `S₀^𝒞 = {0}`.
* **W-P1-NULL** (`cor3_w_p1_null`, `κ = 0`): `y = e` independent of `x`. A8(a) and A8(b) hold, `β^𝒞 = (0, 0)`,
  `α_𝒞 = 0`, `σ_𝒞² = 1`, `S₀^𝒞 = ∅`.

**Part II** (`cor_coef_IIa`, `cor_coef_IIa_window`, `cor_coef_IIb`): the witnesses of `Cor2/NonVacuity.lean`.
* **W-OV** (`cor3_ov_witness`): omitted predictor; all hypotheses of the three Part II mains, with
  `β^𝒞 = (3/2, 0) ≠ β*_𝒞 = (1, 0)`, `σ_𝒞² = 7/4 > σ*² = 1`, `|S₀^𝒞| = 1`, candidate A7′(a) with `φ = 1` and A7′(b) from
  some `n_β` for every `C_β`; the window hypotheses of `cor_coef_IIa_window` hold from some index on for every window.
* **W-NULL** (`cor3_null_witness`): null target `S₀^𝒞 = ∅`, `s_𝒞 = 0`; all hypotheses of `cor_coef_IIa` and
  `cor_coef_IIa_window`.
* `cor3_transfer_witness`: all hypotheses of `cor_coef_IIa_transfer`.
-/

noncomputable section
open scoped BigOperators ENNReal NNReal
open MeasureTheory ProbabilityTheory Finset

namespace SmcBvs

namespace Cor3NV

/-! ## A finite uniform law and its integrals -/

/-- The index set of the eight equally likely sign patterns `s = (s₁, s₂, s₃)`. -/
abbrev I8 := Fin 2 × Fin 2 × Fin 2

/-- A Rademacher sign: `rad 0 = 1`, `rad 1 = -1`. -/
def rad (a : Fin 2) : ℝ := if a = 0 then 1 else -1

lemma rad_zero : rad 0 = 1 := by
  simp [rad]

lemma rad_one : rad 1 = -1 := by
  simp [rad]

/-- A sum over the eight sign patterns, written out. -/
lemma sum8 (f : I8 → ℝ) :
    ∑ s, f s = f (0, 0, 0) + f (0, 0, 1) + f (0, 1, 0) + f (0, 1, 1) +
      f (1, 0, 0) + f (1, 0, 1) + f (1, 1, 0) + f (1, 1, 1) := by
  simp only [Fintype.sum_prod_type, Fin.sum_univ_two]
  ring

/-- The uniform law on the eight points `pt s`, `s ∈ I8`: `∑_s 8⁻¹ δ_{pt s}`. -/
def law8 (pt : I8 → (Fin 2 → ℝ) × ℝ) : Measure ((Fin 2 → ℝ) × ℝ) :=
  ∑ s : I8, (8⁻¹ : ℝ≥0) • Measure.dirac (pt s)

/-- Every real function is integrable under `law8 pt`. -/
lemma law8_integrable (pt : I8 → (Fin 2 → ℝ) × ℝ) (g : (Fin 2 → ℝ) × ℝ → ℝ) :
    Integrable g (law8 pt) := by
  rw [law8]
  exact integrable_finsetSum_measure.2 fun s _ => (integrable_dirac (by simp)).smul_measure_nnreal

/-- `∫ g d(law8 pt) = (∑_s g (pt s)) / 8`. -/
lemma law8_integral (pt : I8 → (Fin 2 → ℝ) × ℝ) (g : (Fin 2 → ℝ) × ℝ → ℝ) :
    ∫ z, g z ∂(law8 pt) = (∑ s, g (pt s)) / 8 := by
  have hint : ∀ s ∈ (Finset.univ : Finset I8),
      Integrable g ((8⁻¹ : ℝ≥0) • Measure.dirac (pt s)) :=
    fun s _ => (integrable_dirac (by simp)).smul_measure_nnreal
  rw [law8, integral_finsetSum_measure hint, Finset.sum_div]
  refine Finset.sum_congr rfl fun s _ => ?_
  rw [integral_smul_nnreal_measure, integral_dirac, NNReal.smul_def, smul_eq_mul]
  push_cast
  ring

/-- Every real function is in `L²(law8 pt)`. -/
lemma law8_memLp (pt : I8 → (Fin 2 → ℝ) × ℝ) (g : (Fin 2 → ℝ) × ℝ → ℝ) : MemLp g 2 (law8 pt) :=
  (memLp_two_iff_integrable_sq (law8_integrable pt g).aestronglyMeasurable).2 (law8_integrable pt _)

/-- `law8 pt` is a probability measure (computed from `∫ 1 = 1`). -/
lemma law8_prob (pt : I8 → (Fin 2 → ℝ) × ℝ) : IsProbabilityMeasure (law8 pt) := by
  have h1 : ∫ _z, (1 : ℝ) ∂(law8 pt) = 1 := by
    rw [law8_integral, sum8]
    norm_num
  rw [integral_const, smul_eq_mul, mul_one, measureReal_def, ENNReal.toReal_eq_one_iff] at h1
  exact ⟨h1⟩

/-! ## The Rademacher rows `((r₁, r₂), κ r₁ + r₃)` -/

/-- The row of the sign pattern `s`: `x = (r₁, r₂)`, `y = κ r₁ + r₃`, `rᵢ = rad sᵢ`. -/
def ptK (κ : ℝ) (s : I8) : (Fin 2 → ℝ) × ℝ := (![rad s.1, rad s.2.1], κ * rad s.1 + rad s.2.2)

lemma ptK_fst0 (κ : ℝ) (s : I8) : (ptK κ s).1 0 = rad s.1 := rfl

lemma ptK_fst1 (κ : ℝ) (s : I8) : (ptK κ s).1 1 = rad s.2.1 := rfl

lemma ptK_snd (κ : ℝ) (s : I8) : (ptK κ s).2 = κ * rad s.1 + rad s.2.2 := rfl

/-- The row law `Q = lawK κ`: `x₁, x₂, e` i.i.d. Rademacher, `y = κ x₁ + e`. -/
def lawK (κ : ℝ) : Measure ((Fin 2 → ℝ) × ℝ) := law8 (ptK κ)

lemma lawK_integral (κ : ℝ) (g : (Fin 2 → ℝ) × ℝ → ℝ) :
    ∫ z, g z ∂(lawK κ) = (∑ s, g (ptK κ s)) / 8 :=
  law8_integral (ptK κ) g

lemma lawK_integrable (κ : ℝ) (g : (Fin 2 → ℝ) × ℝ → ℝ) : Integrable g (lawK κ) :=
  law8_integrable (ptK κ) g

lemma lawK_memLp (κ : ℝ) (g : (Fin 2 → ℝ) × ℝ → ℝ) : MemLp g 2 (lawK κ) :=
  law8_memLp (ptK κ) g

lemma lawK_prob (κ : ℝ) : IsProbabilityMeasure (lawK κ) :=
  law8_prob (ptK κ)

/-- Closes an explicit eight-point average of polynomial expressions in the signs (after `rw [lawK_integral, sum8]`):
evaluates the points and the signs, then `ring1`. The later alternatives are fallbacks for simp-normal-form
variations. -/
macro "cor3nv_eval" : tactic =>
  `(tactic| first
    | (simp only [ptK_fst0, ptK_fst1, ptK_snd, rad_zero, rad_one, Fin.sum_univ_two]; ring1)
    | (simp only [ptK_fst0, ptK_fst1, ptK_snd, rad_zero, rad_one, Fin.sum_univ_two]; done)
    | (simp [ptK_fst0, ptK_fst1, ptK_snd, rad_zero, rad_one, Fin.sum_univ_two]; ring1)
    | (simp [ptK_fst0, ptK_fst1, ptK_snd, rad_zero, rad_one, Fin.sum_univ_two]; done)
    | (norm_num [ptK, rad_zero, rad_one, Fin.sum_univ_two]; done)
    | (simp [ptK, rad_zero, rad_one, Fin.sum_univ_two]; ring1))

/-! ## Population moments and the target of `lawK κ` -/

lemma meanX_K (κ : ℝ) : ∀ j : Fin 2, popMeanX (lawK κ) j = 0 := by
  refine Fin.forall_fin_two.2 ⟨?_, ?_⟩
  · rw [popMeanX, lawK_integral, sum8]
    cor3nv_eval
  · rw [popMeanX, lawK_integral, sum8]
    cor3nv_eval

lemma meanY_K (κ : ℝ) : popMeanY (lawK κ) = 0 := by
  rw [popMeanY, lawK_integral, sum8]
  cor3nv_eval

/-- `Var(x_𝒞) = I₂`. -/
lemma covX_K (κ : ℝ) : popCovX (lawK κ) = 1 := by
  have h00 : popCovX (lawK κ) 0 0 = 1 := by
    simp only [popCovX, Matrix.of_apply, meanX_K, sub_zero]
    rw [lawK_integral, sum8]
    cor3nv_eval
  have h01 : popCovX (lawK κ) 0 1 = 0 := by
    simp only [popCovX, Matrix.of_apply, meanX_K, sub_zero]
    rw [lawK_integral, sum8]
    cor3nv_eval
  have h10 : popCovX (lawK κ) 1 0 = 0 := by
    simp only [popCovX, Matrix.of_apply, meanX_K, sub_zero]
    rw [lawK_integral, sum8]
    cor3nv_eval
  have h11 : popCovX (lawK κ) 1 1 = 1 := by
    simp only [popCovX, Matrix.of_apply, meanX_K, sub_zero]
    rw [lawK_integral, sum8]
    cor3nv_eval
  refine Matrix.ext (Fin.forall_fin_two.2 ⟨Fin.forall_fin_two.2 ⟨?_, ?_⟩, Fin.forall_fin_two.2 ⟨?_, ?_⟩⟩)
  · exact h00.trans (Matrix.one_apply_eq 0).symm
  · exact h01.trans (Matrix.one_apply_ne (by decide)).symm
  · exact h10.trans (Matrix.one_apply_ne (by decide)).symm
  · exact h11.trans (Matrix.one_apply_eq 1).symm

/-- `Cov(x_𝒞, y) = (κ, 0)`. -/
lemma covXY_K (κ : ℝ) : popCovXY (lawK κ) = ![κ, 0] := by
  have h0 : popCovXY (lawK κ) 0 = κ := by
    simp only [popCovXY, meanX_K, meanY_K, sub_zero]
    rw [lawK_integral, sum8]
    cor3nv_eval
  have h1 : popCovXY (lawK κ) 1 = 0 := by
    simp only [popCovXY, meanX_K, meanY_K, sub_zero]
    rw [lawK_integral, sum8]
    cor3nv_eval
  funext j
  revert j
  refine Fin.forall_fin_two.2 ⟨?_, ?_⟩
  · exact h0.trans rfl
  · exact h1.trans rfl

lemma betaC_K (κ : ℝ) : betaC (lawK κ) = ![κ, 0] := by
  rw [betaC, covX_K, covXY_K, inv_one, Matrix.one_mulVec]

lemma alphaC_K (κ : ℝ) : alphaC (lawK κ) = 0 := by
  simp [alphaC, meanY_K, meanX_K]

/-- `E(y - a - x_𝒞ᵀ b)² = a² + (κ - b₀)² + b₁² + 1`. -/
lemma risk_K (κ a : ℝ) (b : Fin 2 → ℝ) :
    popRisk (lawK κ) a b = a ^ 2 + (κ - b 0) ^ 2 + b 1 ^ 2 + 1 := by
  rw [popRisk, lawK_integral, sum8]
  cor3nv_eval

lemma sigma2C_K (κ : ℝ) : sigma2C (lawK κ) = 1 := by
  rw [sigma2C, risk_K, alphaC_K, betaC_K]
  norm_num

lemma one_le_riskInf_K (κ : ℝ) : 1 ≤ popRiskInf (lawK κ) := by
  unfold popRiskInf
  refine le_ciInf fun p => ?_
  rw [risk_K]
  nlinarith [sq_nonneg p.1, sq_nonneg (κ - p.2 0), sq_nonneg (p.2 1)]

/-! ## The probability space of Part I -/

/-- `P = Q^ℕ` on `Ω = ℕ → (Fin 2 → ℝ) × ℝ`. -/
def seqP (κ : ℝ) : Measure (ℕ → (Fin 2 → ℝ) × ℝ) := Measure.infinitePi fun _ : ℕ => lawK κ

/-- The coordinate rows `Z i ω = ω i`. -/
def seqZ : ℕ → (ℕ → (Fin 2 → ℝ) × ℝ) → (Fin 2 → ℝ) × ℝ := fun i ω => ω i

/-- **A8(a)** for the Rademacher rows, for every `κ`. -/
theorem fixedCandA8a_K (κ : ℝ) : FixedCandA8a 2 (lawK κ) (seqP κ) seqZ := by
  have : IsProbabilityMeasure (lawK κ) := lawK_prob κ
  have : ∀ _ : ℕ, IsProbabilityMeasure (lawK κ) := fun _ => lawK_prob κ
  have hP : IsProbabilityMeasure (seqP κ) := by
    unfold seqP
    infer_instance
  have hI : iIndepFun seqZ (seqP κ) :=
    iIndepFun_infinitePi (P := fun _ : ℕ => lawK κ)
      (X := fun _ (z : (Fin 2 → ℝ) × ℝ) => z) (fun _ => measurable_id)
  have hdet : (popCovX (lawK κ)).det ≠ 0 := by
    rw [covX_K, Matrix.det_one]
    exact one_ne_zero
  have hpos : 0 < popRiskInf (lawK κ) := lt_of_lt_of_le one_pos (one_le_riskInf_K κ)
  exact
    { k_ge_two := le_rfl
      Q_prob := lawK_prob κ
      P_prob := hP
      Z_meas := fun i => measurable_pi_apply i
      Z_indep := hI
      Z_law := fun i => Measure.infinitePi_map_eval (fun _ : ℕ => lawK κ) i
      y_memLp := lawK_memLp κ _
      x_memLp := fun _ => lawK_memLp κ _
      cov_nonsing := hdet
      sigma2_pos := hpos }

/-- **A8(b)** for the Rademacher rows (every function is integrable under a finite law). -/
theorem fixedCandA8b_K (κ : ℝ) : FixedCandA8b (lawK κ) :=
  fun _ => lawK_integrable κ _

lemma S0C_one : S0C (lawK 1) = {0} := by
  ext j
  revert j
  refine Fin.forall_fin_two.2 ⟨?_, ?_⟩ <;> simp [S0C, betaC_K]

lemma S0C_zero : S0C (lawK 0) = ∅ := by
  ext j
  revert j
  refine Fin.forall_fin_two.2 ⟨?_, ?_⟩ <;> simp [S0C, betaC_K]

end Cor3NV

open Cor3NV

/-! ## Part I witnesses -/

/-- **W-P1-NONNULL (non-vacuity of `cor_coef_Ia`, `cor_coef_Ib` with a nonempty target).** `x₁, x₂, e` i.i.d.
Rademacher, `y = x₁ + e`, one i.i.d. sequence on `Ω = ℕ → (Fin 2 → ℝ) × ℝ` with `P = Q^ℕ`: A8(a) and A8(b) hold,
`β^𝒞 = (1, 0)`, `α_𝒞 = 0`, `σ_𝒞² = 1` and `S₀^𝒞 = {0}`. -/
theorem cor3_w_p1_nonnull :
    FixedCandA8a 2 (lawK 1) (seqP 1) seqZ ∧ FixedCandA8b (lawK 1) ∧ S0C (lawK 1) = {0} ∧
      betaC (lawK 1) = ![1, 0] ∧ alphaC (lawK 1) = 0 ∧ sigma2C (lawK 1) = 1 :=
  ⟨fixedCandA8a_K 1, fixedCandA8b_K 1, S0C_one, betaC_K 1, alphaC_K 1, sigma2C_K 1⟩

/-- **W-P1-NULL (non-vacuity of `cor_coef_Ia`, `cor_coef_Ib` with `S₀^𝒞 = ∅`).** `x₁, x₂, y` i.i.d. Rademacher
(`y` independent of the candidates): A8(a) and A8(b) hold, `β^𝒞 = (0, 0)`, `α_𝒞 = 0`, `σ_𝒞² = 1` and
`S₀^𝒞 = ∅`. -/
theorem cor3_w_p1_null :
    FixedCandA8a 2 (lawK 0) (seqP 0) seqZ ∧ FixedCandA8b (lawK 0) ∧ S0C (lawK 0) = ∅ ∧
      betaC (lawK 0) = ![0, 0] ∧ alphaC (lawK 0) = 0 ∧ sigma2C (lawK 0) = 1 :=
  ⟨fixedCandA8a_K 0, fixedCandA8b_K 0, S0C_zero, betaC_K 0, alphaC_K 0, sigma2C_K 0⟩

/-! ## Part II witnesses -/

/-- The window hypotheses of `cor_coef_IIa_window` hold from some index on, for every window `c > 0`, whenever the
global candidate A4 and A5 hold. -/
theorem cor3_window_of_global {tr : TruthSeq} {L cψ : ℝ} (hSG : SubGaussian tr L)
    (hNC : NoNearCollinearity tr cψ) (c : ℝ) (hc : 0 < c) :
    ∃ nc : ℕ, ∀ n : ℕ, nc ≤ n → SubGaussianAt tr L c n ∧ NoNearCollinearityAt tr cψ c n := by
  obtain ⟨n1, h1⟩ := hSG.mgf_le c hc
  obtain ⟨n2, h2⟩ := hNC.lmin_ge c hc
  exact ⟨max n1 n2, fun n hn => ⟨h1 n (le_of_max_le_left hn), h2 n (le_of_max_le_right hn)⟩⟩

/-- **W-OV (non-vacuity of `cor_coef_IIa`, `cor_coef_IIa_window`, `cor_coef_IIb`).** The omitted-predictor witness
of `Cor2/NonVacuity.lean`: A9′, A10 (every `s_𝒞 ≥ 1`), `|S₀^𝒞| = 1`, candidate A3–A6, candidate A7′(a) with `φ = 1`,
candidate A7′(b) from some `n_β` for every `C_β` (in particular every `C_β > C_sel(s_𝒞, A)`), and the window
hypotheses from some index on for every window. The target differs from the full-model coefficient:
`β^𝒞 = (3/2, 0)` while `β*_𝒞 = (1, 0)`, and `σ_𝒞² = 7/4 > σ*² = 1`. -/
theorem cor3_ov_witness :
    CandGaussianResidual trOV QOV (fun n => Data n 3) PstarOV (fun _ => candProjectData cor2Emb) ∧
    (∀ sC : ℕ, 1 ≤ sC → Sparsity trOV sC) ∧ (∀ n : ℕ, 1 ≤ (trOV.S0 n).card) ∧
    (∀ n : ℕ, (trOV.S0 n).card = 1) ∧
    (∀ A : ℝ, 1 ≤ A → Dimension trOV A) ∧ (∀ L : ℝ, 1 ≤ L → SubGaussian trOV L) ∧
    (∀ cψ : ℝ, 0 < cψ → NoNearCollinearity trOV cψ) ∧
    (∀ κbar : ℝ, 9 / 7 ≤ κbar → BoundedSNR trOV κbar) ∧
    (∀ A : ℝ, SmallSetFloor trOV A 1) ∧
    (∀ Cβ : ℝ, ∃ nβ : ℕ, ∀ n : ℕ, nβ ≤ n → BetaMinAt trOV 1 Cβ n) ∧
    (∀ L cψ : ℝ, 1 ≤ L → 0 < cψ → ∀ c : ℝ, 0 < c → ∃ nc : ℕ, ∀ n : ℕ, nc ≤ n →
      SubGaussianAt trOV L c n ∧ NoNearCollinearityAt trOV cψ c n) ∧
    (∀ n : ℕ, trOV.β n ⟨0, by show 0 < 2; decide⟩ = 3 / 2 ∧
      trOV.β n ⟨1, by show 1 < 2; decide⟩ = 0) ∧
    (∀ n : ℕ, trOV.β n ⟨0, by show 0 < 2; decide⟩ ≠ 1) ∧
    (∀ n : ℕ, trOV.σ n ^ 2 = 7 / 4) ∧ (∀ n : ℕ, 1 < trOV.σ n ^ 2) := by
  obtain ⟨hA9, hSp, hcard, hDim, hSG, hNC, hSNR, hFl, hβ⟩ := omitted_predictor_witness
  have hb0 : ∀ n : ℕ, trOV.β n ⟨0, by show 0 < 2; decide⟩ = 3 / 2 := fun _ => by
    change (if (⟨0, by decide⟩ : Fin 2) = 0 then (3 / 2 : ℝ) else 0) = 3 / 2
    split_ifs with h
    · rfl
    · exact absurd (by decide : (⟨0, by decide⟩ : Fin 2) = 0) h
  have hb1 : ∀ n : ℕ, trOV.β n ⟨1, by show 1 < 2; decide⟩ = 0 := fun _ => by
    change (if (⟨1, by decide⟩ : Fin 2) = 0 then (3 / 2 : ℝ) else 0) = 0
    split_ifs with h
    · exact absurd (congrArg Fin.val h) (by decide)
    · rfl
  have hσ : ∀ n : ℕ, trOV.σ n ^ 2 = 7 / 4 := fun n => by
    show (Real.sqrt 7 / 2) ^ 2 = 7 / 4
    rw [div_pow, Real.sq_sqrt (by norm_num)]
    norm_num
  have hne : ∀ n : ℕ, trOV.β n ⟨0, by show 0 < 2; decide⟩ ≠ 1 := fun n => by
    rw [hb0 n]
    norm_num
  have hgt : ∀ n : ℕ, 1 < trOV.σ n ^ 2 := fun n => by
    rw [hσ n]
    norm_num
  exact ⟨hA9, hSp, fun n => (hcard n).ge, hcard, hDim, hSG, hNC, hSNR, hFl, hβ,
    fun L cψ hL hcψ c hc => cor3_window_of_global (hSG L hL) (hNC cψ hcψ) c hc,
    fun n => ⟨hb0 n, hb1 n⟩, hne, hσ, hgt⟩

/-- **W-NULL (non-vacuity of `cor_coef_IIa`, `cor_coef_IIa_window` with `s_𝒞 = 0`).** The null-target witness of
`Cor2/NonVacuity.lean`: A9′, A10 with `s_𝒞 = 0` (`S₀^𝒞 = ∅`), candidate A3–A6 for every admissible constant, and the
window hypotheses from some index on for every window. -/
theorem cor3_null_witness :
    CandGaussianResidual trNull QNull (fun n => Data n 3) PstarNull (fun _ => candProjectData cor2Emb) ∧
    Sparsity trNull 0 ∧ (∀ n : ℕ, trNull.S0 n = ∅) ∧
    (∀ A : ℝ, 1 ≤ A → Dimension trNull A) ∧ (∀ L : ℝ, 1 ≤ L → SubGaussian trNull L) ∧
    (∀ cψ : ℝ, 0 < cψ → NoNearCollinearity trNull cψ) ∧
    (∀ κbar : ℝ, 0 < κbar → BoundedSNR trNull κbar) ∧
    (∀ L cψ : ℝ, 1 ≤ L → 0 < cψ → ∀ c : ℝ, 0 < c → ∃ nc : ℕ, ∀ n : ℕ, nc ≤ n →
      SubGaussianAt trNull L c n ∧ NoNearCollinearityAt trNull cψ c n) := by
  obtain ⟨hA9, hSp, _, hDim, hSG, hNC, hSNR⟩ := null_target_witness
  exact ⟨hA9, hSp 0, trNull_S0, hDim, hSG, hNC, hSNR,
    fun L cψ hL hcψ c hc => cor3_window_of_global (hSG L hL) (hNC cψ hcψ) c hc⟩

/-! ## The transfer witness -/

private theorem cor3_nv_eps_eq {M : ℝ} (hM : 0 ≤ M) (n : ℕ) :
    epsN M n = Real.sqrt M * rN n := by
  unfold epsN rN
  rw [mul_div_assoc, Real.sqrt_mul hM]

open Filter in
/-- The two law-free cutoffs of Appendix A5 (`ε_n ≤ 1/(29 L²)` and `m_M ≤ (C_q M + 1) log n`), for one `M > 0`. -/
private theorem cor3_nv_cutoff (sC : ℕ) (A L C1 M : ℝ) (hA : 1 ≤ A) (hL : 1 ≤ L) (hpos : 0 < M) :
    ∃ K : ℕ, ∀ n : ℕ, K ≤ n →
      epsN M n ≤ 1 / (29 * L ^ 2) ∧
      (mM sC C1 M : ℝ) ≤ (Cq sC A * M + 1) * Real.log n := by
  have ht : Tendsto (fun n : ℕ => epsN M n) atTop (nhds 0) := by
    simp only [cor3_nv_eps_eq hpos.le]
    simpa only [mul_zero] using TS.tendsto_rN.const_mul (Real.sqrt M)
  have hLpos : 0 < L := zero_lt_one.trans_le hL
  have he : (0 : ℝ) < 1 / (29 * L ^ 2) := by positivity
  obtain ⟨ne, hne⟩ := eventually_atTop.1 (ht.eventually (ge_mem_nhds he))
  have hc : 0 < Cq sC A * M + 1 :=
    add_pos (mul_pos (Cq_pos sC (zero_lt_one.trans_le hA).le) hpos) zero_lt_one
  have hlog : Tendsto (fun n : ℕ => Real.log (n : ℝ)) atTop atTop :=
    Real.tendsto_log_atTop.comp tendsto_natCast_atTop_atTop
  obtain ⟨nm, hnm⟩ := eventually_atTop.1 (hlog.eventually
    (eventually_ge_atTop ((mM sC C1 M : ℝ) / (Cq sC A * M + 1))))
  refine ⟨max ne nm, fun n hn => ⟨hne n ((le_max_left _ _).trans hn), ?_⟩⟩
  have h := (div_le_iff₀ hc).1 (hnm n ((le_max_right _ _).trans hn))
  simpa only [mul_comm (Real.log (n : ℝ))] using h

/-- **W-TR (non-vacuity of `cor_coef_IIa_transfer`).** All premises of `cor_coef_IIa_transfer` are jointly
satisfiable, for `s_𝒞 = A = L = 1` and the constants `C₁`, `c_H`, `M = M₀` of Corollary 2(i) itself, by the
omitted-predictor law `trOV` of `Cor2/NonVacuity.lean`: candidate A9′, A10, A3 (`Sparsity`, `Dimension`), the
candidate A4 on the window `c = C_q M + 1`, `ε_n ≤ 1/(29 L²)`, `m_M ≤ (C_q M + 1) log n`, and the display of
Corollary 2(i), all at one common sample size `n` (the maximum of the four onsets). -/
theorem cor3_transfer_witness :
    ∃ (C1 cH M : ℝ) (n : ℕ), 0 < C1 ∧ 0 < M ∧
      CandGaussianResidual trOV QOV (fun n => Data n 3) PstarOV (fun _ => candProjectData cor2Emb) ∧
      Sparsity trOV 1 ∧ Dimension trOV 1 ∧
      SubGaussianAt trOV 1 (Cq 1 1 * M + 1) n ∧
      epsN M n ≤ 1 / (29 * (1 : ℝ) ^ 2) ∧
      (mM 1 C1 M : ℝ) ≤ (Cq 1 1 * M + 1) * Real.log n ∧
      PstarOV n {ω | Exceptional (candProjectData cor2Emb ω) ∨
          (n : ℝ) ^ (-(cH * M)) < postProb (candProjectData cor2Emb ω) (fun S θ v =>
            epsN M n < dH trOV n (candProjectData cor2Emb ω) S θ v ∨
            ((trOV.S0 n).card : ℝ) + C1 * M < (S.card : ℝ))}
        ≤ ENNReal.ofReal ((n : ℝ) ^ (-(cH * M))) := by
  obtain ⟨hA9, hSp, _, hDim, hSG, hNC, hSNR, _, _⟩ := omitted_predictor_witness
  obtain ⟨C1, hC1, hall⟩ := cor_many_dist 1 1 1 (9 / 7) le_rfl one_pos (by norm_num)
  obtain ⟨cH, _, M0, hM0, hM⟩ := hall 1 le_rfl
  have hMpos : 0 < M0 := zero_lt_one.trans_le hM0
  obtain ⟨n0, hn0⟩ := hM trOV QOV (fun n => Data n 3) PstarOV (fun _ => candProjectData cor2Emb)
    hA9 (hSp 1 le_rfl) (hDim 1 le_rfl) (hSG 1 le_rfl) (hNC 1 one_pos) (hSNR (9 / 7) le_rfl) M0 le_rfl
  have hc : 0 < Cq 1 1 * M0 + 1 :=
    add_pos (mul_pos (Cq_pos 1 (by norm_num : (0 : ℝ) ≤ 1)) hMpos) zero_lt_one
  obtain ⟨n1, hn1⟩ := cor3_window_of_global (hSG 1 le_rfl) (hNC 1 one_pos) (Cq 1 1 * M0 + 1) hc
  obtain ⟨K, hK⟩ := cor3_nv_cutoff 1 1 1 C1 M0 le_rfl le_rfl hMpos
  have hn : n0 ≤ max (max n0 n1) K := (le_max_left _ _).trans (le_max_left _ _)
  have hn' : n1 ≤ max (max n0 n1) K := (le_max_right _ _).trans (le_max_left _ _)
  have hK' : K ≤ max (max n0 n1) K := le_max_right _ _
  exact ⟨C1, cH, M0, max (max n0 n1) K, hC1, hMpos, hA9, hSp 1 le_rfl, hDim 1 le_rfl,
    (hn1 _ hn').1, (hK _ hK').1, (hK _ hK').2, hn0 _ hn⟩

end SmcBvs
