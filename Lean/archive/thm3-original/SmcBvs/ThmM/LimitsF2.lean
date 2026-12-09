import SmcBvs.ThmM.ScoreF1
import SmcBvs.ThmM.PopM0

/-!
# Theorem 3 (`thm:mis`), Lemma `A3:F2`: almost-sure limits on one null set

Manuscript: `appendix/A3_thm3.tex` §`A3:sec-F2` (Lemma `A3:F2`, eq. `A3:lim`, parts (a)–(c)).

## Contents
* Sample moments `sampleCovX` (`Σ̂`), `sampleCovXY` (`ĉ_{xy}`), `sampleCovXS`, `sampleCovXSy`, `sampleGamma`
  (`n⁻¹ 𝕫_Sᵀ 𝕫_S`), `sampleGammaUniv` (`n⁻¹ 𝕫_𝒞ᵀ 𝕫_𝒞`), `sampleCorrX` (`R̂`).
* `Omega0 Q P Z hA8a`: intersection of the strong-law events of the finitely many moment functions
  `r_a r_b`, `r = (1, y, x)`, made measurable with `toMeasurable`; `measurableSet_Omega0`, `measure_Omega0`.
  It depends only on `Q, P, Z` (not on `S` or `ε`).
* `lemma_F2_lim` (eq. `A3:lim`), `lemma_F2_a` (eventual regularity, scale bounds and `λ_min` bounds; the `λ_min`
  bounds use the elementary perturbation inequality `quad_ge_of_near`, no eigenvalue perturbation theory),
  `rssRaw_eq_schur`, `rssRaw_empty` (least squares with an intercept), `lemma_F2_b`, `lemma_F2_c`.
* Deterministic identities: `dcol_sq_eq` (`d̂_j² = Σ̂_jj`), `gram_apply_eq` (`G_S = (n - 1) R̂_S`),
  `sampleGamma_quad` (zero padding `S ⊆ 𝒞`).

All binders explicit; no `variable` blocks, no instances, no placeholders; only the standard axioms
(`propext`, `Classical.choice`, `Quot.sound`). Deviations from the paper (strengthenings): `rssRaw_eq_schur` and
`lemma_F2_c` do not need `S ≠ ∅`; `lemma_F2_c` does not need `E_n` symmetric.
-/

noncomputable section
open scoped BigOperators ENNReal Matrix Topology
open MeasureTheory ProbabilityTheory Filter

namespace SmcBvs.ThmM

/-! ## Sample moments -/

/-- `Σ̂`, the sample covariance matrix of the candidates. -/
def sampleCovX {n k : ℕ} (D : Data n k) : Matrix (Fin k) (Fin k) ℝ :=
  Matrix.of fun j l => (∑ i : Fin n, (xcol D j i - xbar D j) * (xcol D l i - xbar D l)) / ((n : ℝ) - 1)

/-- `ĉ_{xy}`, the sample covariance of the candidates with the response. -/
def sampleCovXY {n k : ℕ} (D : Data n k) : Fin k → ℝ :=
  fun j => (∑ i : Fin n, (xcol D j i - xbar D j) * (yraw D i - ybar D)) / ((n : ℝ) - 1)

/-- `Σ̂_S`. -/
def sampleCovXS {n k : ℕ} (D : Data n k) (S : Finset (Fin k)) : Matrix S S ℝ :=
  (sampleCovX D).submatrix Subtype.val Subtype.val

/-- `ĉ_{Sy}`. -/
def sampleCovXSy {n k : ℕ} (D : Data n k) (S : Finset (Fin k)) : S → ℝ :=
  fun j => sampleCovXY D j.1

/-- `n⁻¹ 𝕫_Sᵀ 𝕫_S` with `𝕫_S = [1, 𝕏_S]`. -/
def sampleGamma {n k : ℕ} (D : Data n k) (S : Finset (Fin k)) : Matrix (Option S) (Option S) ℝ :=
  (1 / (n : ℝ)) • ((Zmat D S)ᵀ * Zmat D S)

/-- `n⁻¹ 𝕫_𝒞ᵀ 𝕫_𝒞`, written with `popZ`. -/
def sampleGammaUniv {n k : ℕ} (D : Data n k) : Matrix (Option (Fin k)) (Option (Fin k)) ℝ :=
  Matrix.of fun o₁ o₂ => (∑ i : Fin n, popZ (D i).1 o₁ * popZ (D i).1 o₂) / (n : ℝ)

/-! ## The extended row `(1, y, x)` and the strong-law event -/

/-- The extended row: `none ↦ 1`, `some none ↦ y`, `some (some j) ↦ x_j`. -/
def rowExt {k : ℕ} (z : (Fin k → ℝ) × ℝ) : Option (Option (Fin k)) → ℝ
  | none => 1
  | some none => z.2
  | some (some j) => z.1 j

/-- The moment function `z ↦ r_a(z) r_b(z)` (covers `x_j`, `y`, `x_j x_l`, `x_j y`, `y²`). -/
def momF {k : ℕ} (c : Option (Option (Fin k)) × Option (Option (Fin k))) (z : (Fin k → ℝ) × ℝ) : ℝ :=
  rowExt z c.1 * rowExt z c.2

theorem measurable_rowExt {k : ℕ} (c : Option (Option (Fin k))) :
    Measurable fun z : (Fin k → ℝ) × ℝ => rowExt z c := by
  rcases c with _ | _ | j
  · exact measurable_const
  · exact measurable_snd
  · exact (measurable_pi_apply j).comp measurable_fst

theorem memLp_rowExt {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopMoments Q)
    (c : Option (Option (Fin k))) : MemLp (fun z : (Fin k → ℝ) × ℝ => rowExt z c) 2 Q := by
  rcases c with _ | _ | j
  · exact memLp_const_Q Q h 1
  · exact h.y_memLp
  · exact h.x_memLp j

theorem measurable_momF {k : ℕ} (c : Option (Option (Fin k)) × Option (Option (Fin k))) :
    Measurable (momF c) :=
  (measurable_rowExt c.1).mul (measurable_rowExt c.2)

theorem integrable_momF {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopMoments Q)
    (c : Option (Option (Fin k)) × Option (Option (Fin k))) : Integrable (momF c) Q :=
  integrable_mul_of_memLp_two (memLp_rowExt Q h c.1) (memLp_rowExt Q h c.2)

/-- The strong-law event of one moment function. -/
def sllnSet {k : ℕ} {Ω : Type*} (Q : Measure ((Fin k → ℝ) × ℝ)) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ)
    (c : Option (Option (Fin k)) × Option (Option (Fin k))) : Set Ω :=
  {ω | Tendsto (fun n : ℕ => (∑ i ∈ Finset.range n, momF c (Z i ω)) / n) atTop
    (𝓝 (∫ z, momF c z ∂Q))}

/-- The strong law for one moment function. -/
theorem slln_ae {k : ℕ} {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ))
    (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (hA8a : FixedCandA8a k Q P Z)
    (c : Option (Option (Fin k)) × Option (Option (Fin k))) :
    ∀ᵐ ω ∂P, ω ∈ sllnSet Q Z c := by
  have hQ := PopA8.of_A8a k Q P Z hA8a
  have hg : Measurable (momF c) := measurable_momF c
  have hgi : Integrable (momF c) Q := integrable_momF Q hQ.toPopMoments c
  have hint : Integrable (fun ω => momF c (Z 0 ω)) P := by
    have h1 : Integrable (momF c) (P.map (Z 0)) := by
      rw [hA8a.Z_law 0]
      exact hgi
    exact h1.comp_measurable (hA8a.Z_meas 0)
  have hid : ∀ i, IdentDistrib (fun ω => momF c (Z i ω)) (fun ω => momF c (Z 0 ω)) P P := by
    intro i
    have h0 : IdentDistrib (Z i) (Z 0) P P :=
      ⟨(hA8a.Z_meas i).aemeasurable, (hA8a.Z_meas 0).aemeasurable, by
        rw [hA8a.Z_law i, hA8a.Z_law 0]⟩
    exact h0.comp hg
  have hlim : ∫ ω, momF c (Z 0 ω) ∂P = ∫ z, momF c z ∂Q := by
    rw [← hA8a.Z_law 0, integral_map (hA8a.Z_meas 0).aemeasurable hg.aestronglyMeasurable]
  have hs := strong_law_ae_real (fun i ω => momF c (Z i ω)) hint
    (fun i j hij => (hA8a.Z_indep.comp (fun _ => momF c) (fun _ => hg)).indepFun hij) hid
  filter_upwards [hs] with ω hω
  show Tendsto _ _ _
  rw [← hlim]
  exact hω

/-- **The event `Ω₀`** of Lemma `A3:F2`: the intersection of finitely many strong-law events, made measurable.
It depends only on `Q`, `P`, `Z` (not on `S` or `ε`). -/
def Omega0 {k : ℕ} {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ)) (P : Measure Ω)
    (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (_hA8a : FixedCandA8a k Q P Z) : Set Ω :=
  ⋂ c : Option (Option (Fin k)) × Option (Option (Fin k)), (toMeasurable P (sllnSet Q Z c)ᶜ)ᶜ

theorem measurableSet_Omega0 {k : ℕ} {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ))
    (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (hA8a : FixedCandA8a k Q P Z) :
    MeasurableSet (Omega0 Q P Z hA8a) :=
  MeasurableSet.iInter fun _ => (measurableSet_toMeasurable _ _).compl

theorem measure_Omega0 {k : ℕ} {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ))
    (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (hA8a : FixedCandA8a k Q P Z) :
    P (Omega0 Q P Z hA8a) = 1 := by
  have := hA8a.P_prob
  rw [← prob_compl_eq_zero_iff (measurableSet_Omega0 Q P Z hA8a)]
  unfold Omega0
  rw [Set.compl_iInter]
  refine measure_iUnion_null fun c => ?_
  rw [compl_compl, measure_toMeasurable]
  exact ae_iff.mp (slln_ae Q P Z hA8a c)

theorem mem_sllnSet_of_mem_Omega0 {k : ℕ} {Ω : Type*} [MeasurableSpace Ω]
    (Q : Measure ((Fin k → ℝ) × ℝ)) (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ)
    (hA8a : FixedCandA8a k Q P Z) {ω : Ω} (hω : ω ∈ Omega0 Q P Z hA8a)
    (c : Option (Option (Fin k)) × Option (Option (Fin k))) : ω ∈ sllnSet Q Z c := by
  have h1 := Set.mem_iInter.mp hω c
  have h2 : (sllnSet Q Z c)ᶜ ⊆ toMeasurable P (sllnSet Q Z c)ᶜ := subset_toMeasurable _ _
  by_contra hc
  exact h1 (h2 hc)

/-! ## Deterministic sample-moment algebra -/

/-- The sample covariance `(n - 1)⁻¹ ∑ (u_i - ū)(v_i - v̄)` of two vectors. -/
def covCols {n : ℕ} (u v : Fin n → ℝ) : ℝ :=
  (∑ i, (u i - smean u) * (v i - smean v)) / ((n : ℝ) - 1)

theorem sum_eq_mul_smean {n : ℕ} (u : Fin n → ℝ) : ∑ i, u i = (n : ℝ) * smean u := by
  unfold smean
  rcases Nat.eq_zero_or_pos n with hn | hn
  · subst hn
    simp
  · have : (n : ℝ) ≠ 0 := by exact_mod_cast hn.ne'
    field_simp

/-- `covCols u v = n/(n-1) (mean(uv) - ū v̄)`. -/
theorem covCols_eq {n : ℕ} (u v : Fin n → ℝ) :
    covCols u v = (n : ℝ) / ((n : ℝ) - 1) * (smean (fun i => u i * v i) - smean u * smean v) := by
  unfold covCols
  have e : ∑ i, (u i - smean u) * (v i - smean v)
      = ∑ i, u i * v i - smean v * ∑ i, u i - smean u * ∑ i, v i + (n : ℝ) * (smean u * smean v) := by
    have h1 : ∀ i, (u i - smean u) * (v i - smean v)
        = u i * v i - smean v * u i - smean u * v i + smean u * smean v := fun i => by ring
    simp only [h1, Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum, Finset.sum_const,
      Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
    ring
  rw [e, sum_eq_mul_smean u, sum_eq_mul_smean v, sum_eq_mul_smean (fun i => u i * v i)]
  ring

theorem ssd_eq_sqrt_covCols {n : ℕ} (u : Fin n → ℝ) : ssd u = Real.sqrt (covCols u u) := by
  unfold ssd covCols
  simp only [sq]

/-- `E(f - Ef)(g - Eg) = E fg - Ef Eg`. -/
theorem integral_cov {α : Type*} [MeasurableSpace α] (μ : Measure α) (hμ : IsProbabilityMeasure μ)
    {f g : α → ℝ} (hf : MemLp f 2 μ) (hg : MemLp g 2 μ) :
    ∫ z, (f z - ∫ w, f w ∂μ) * (g z - ∫ w, g w ∂μ) ∂μ
      = ∫ z, f z * g z ∂μ - (∫ z, f z ∂μ) * ∫ z, g z ∂μ := by
  have hf1 : Integrable f μ := hf.integrable one_le_two
  have hg1 : Integrable g μ := hg.integrable one_le_two
  have hfg : Integrable (fun z => f z * g z) μ := integrable_mul_of_memLp_two hf hg
  have e : ∀ z, (f z - ∫ w, f w ∂μ) * (g z - ∫ w, g w ∂μ)
      = (f z * g z - (∫ w, g w ∂μ) * f z) - ((∫ w, f w ∂μ) * g z - (∫ w, f w ∂μ) * ∫ w, g w ∂μ) :=
    fun z => by ring
  set a := ∫ w, f w ∂μ
  set b := ∫ w, g w ∂μ
  have i1 : Integrable (fun z => f z * g z - b * f z) μ := hfg.sub (hf1.const_mul b)
  have i2 : Integrable (fun z => a * g z - a * b) μ := (hg1.const_mul a).sub (integrable_const _)
  have j1 : ∫ z, (f z * g z - b * f z) ∂μ = ∫ z, f z * g z ∂μ - b * a := by
    rw [integral_sub hfg (hf1.const_mul b), integral_const_mul]
  have j2 : ∫ z, (a * g z - a * b) ∂μ = a * b - a * b := by
    rw [integral_sub (hg1.const_mul a) (integrable_const _), integral_const_mul, integral_const]
    simp only [probReal_univ, one_smul]
    rfl
  rw [integral_congr_ae (Filter.Eventually.of_forall e), integral_sub i1 i2, j1, j2]
  ring

/-! ## Sample means along one path -/

theorem smean_prefix {k : ℕ} {Ω : Type*} (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (ω : Ω)
    (f : (Fin k → ℝ) × ℝ → ℝ) (n : ℕ) :
    smean (fun i : Fin n => f (prefixData Z n ω i)) = (∑ i ∈ Finset.range n, f (Z i ω)) / n := by
  unfold smean
  rw [← Fin.sum_univ_eq_sum_range (fun i => f (Z i ω)) n]
  rfl

theorem tendsto_smean_mom {k : ℕ} {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ))
    (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (hA8a : FixedCandA8a k Q P Z) {ω : Ω}
    (hω : ω ∈ Omega0 Q P Z hA8a) (a b : Option (Option (Fin k))) :
    Tendsto (fun n : ℕ => smean (fun i : Fin n =>
        rowExt (prefixData Z n ω i) a * rowExt (prefixData Z n ω i) b)) atTop
      (𝓝 (∫ z, rowExt z a * rowExt z b ∂Q)) := by
  have h := mem_sllnSet_of_mem_Omega0 Q P Z hA8a hω (a, b)
  refine Tendsto.congr (fun n => ?_) h
  exact (smean_prefix Z ω (momF (a, b)) n).symm

theorem tendsto_smean_rowExt {k : ℕ} {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ))
    (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (hA8a : FixedCandA8a k Q P Z) {ω : Ω}
    (hω : ω ∈ Omega0 Q P Z hA8a) (a : Option (Option (Fin k))) :
    Tendsto (fun n : ℕ => smean (fun i : Fin n => rowExt (prefixData Z n ω i) a)) atTop
      (𝓝 (∫ z, rowExt z a ∂Q)) := by
  have h := tendsto_smean_mom Q P Z hA8a hω none a
  have e1 : ∀ z : (Fin k → ℝ) × ℝ, rowExt z none * rowExt z a = rowExt z a := fun z => one_mul _
  simp only [e1] at h
  exact h

theorem tendsto_nat_div_sub_one : Tendsto (fun n : ℕ => (n : ℝ) / ((n : ℝ) - 1)) atTop (𝓝 1) := by
  refine (tendsto_natCast_div_add_atTop (-1 : ℝ)).congr fun n => ?_
  rw [sub_eq_add_neg]

theorem tendsto_covCols {k : ℕ} {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ))
    (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (hA8a : FixedCandA8a k Q P Z) {ω : Ω}
    (hω : ω ∈ Omega0 Q P Z hA8a) (a b : Option (Option (Fin k))) :
    Tendsto (fun n : ℕ => covCols (fun i : Fin n => rowExt (prefixData Z n ω i) a)
        (fun i : Fin n => rowExt (prefixData Z n ω i) b)) atTop
      (𝓝 (∫ z, (rowExt z a - ∫ w, rowExt w a ∂Q) * (rowExt z b - ∫ w, rowExt w b ∂Q) ∂Q)) := by
  have hQ := PopA8.of_A8a k Q P Z hA8a
  rw [integral_cov Q hA8a.Q_prob (memLp_rowExt Q hQ.toPopMoments a) (memLp_rowExt Q hQ.toPopMoments b)]
  simp only [covCols_eq]
  have h := tendsto_nat_div_sub_one.mul ((tendsto_smean_mom Q P Z hA8a hω a b).sub
    ((tendsto_smean_rowExt Q P Z hA8a hω a).mul (tendsto_smean_rowExt Q P Z hA8a hω b)))
  rw [one_mul] at h
  exact h

theorem popZ_eq_rowExt {k : ℕ} (z : (Fin k → ℝ) × ℝ) (o : Option (Fin k)) :
    popZ z.1 o = rowExt z (Option.map some o) := by
  cases o <;> rfl

theorem tendsto_matrix_of_entries {ι m n : Type*} {l : Filter ι} {A : ι → Matrix m n ℝ}
    {M : Matrix m n ℝ} (h : ∀ i j, Tendsto (fun t => A t i j) l (𝓝 (M i j))) :
    Tendsto A l (𝓝 M) :=
  tendsto_pi_nhds.2 fun i => tendsto_pi_nhds.2 fun j => h i j

theorem popVarY_nonneg {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) : 0 ≤ popVarY Q :=
  integral_nonneg fun _ => sq_nonneg _

/-- **Lemma `A3:F2`, eq. `A3:lim`.** On `Ω₀`: `x̄ → m`, `ȳ → E y`, `Σ̂ → Σ`, `ĉ_{xy} → c_{xy}`, `s_y² → τ_y²`,
`n⁻¹ 𝕫_𝒞ᵀ 𝕫_𝒞 → Γ`. -/
theorem lemma_F2_lim {k : ℕ} {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ))
    (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (hA8a : FixedCandA8a k Q P Z) {ω : Ω}
    (hω : ω ∈ Omega0 Q P Z hA8a) :
    Tendsto (fun n => xbar (prefixData Z n ω)) atTop (𝓝 (popMeanX Q)) ∧
    Tendsto (fun n => ybar (prefixData Z n ω)) atTop (𝓝 (popMeanY Q)) ∧
    Tendsto (fun n => sampleCovX (prefixData Z n ω)) atTop (𝓝 (popCovX Q)) ∧
    Tendsto (fun n => sampleCovXY (prefixData Z n ω)) atTop (𝓝 (popCovXY Q)) ∧
    Tendsto (fun n => sy (prefixData Z n ω) ^ 2) atTop (𝓝 (popVarY Q)) ∧
    Tendsto (fun n => sampleGammaUniv (prefixData Z n ω)) atTop (𝓝 (popGamma Q)) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · exact tendsto_pi_nhds.2 fun j => tendsto_smean_rowExt Q P Z hA8a hω (some (some j))
  · exact tendsto_smean_rowExt Q P Z hA8a hω (some none)
  · exact tendsto_matrix_of_entries fun j l => tendsto_covCols Q P Z hA8a hω (some (some j)) (some (some l))
  · exact tendsto_pi_nhds.2 fun j => tendsto_covCols Q P Z hA8a hω (some (some j)) (some none)
  · have h := tendsto_covCols Q P Z hA8a hω (some none) (some none)
    have h2 := ((Real.continuous_sqrt.tendsto _).comp h).pow 2
    have hv : (∫ z, (rowExt z (some none) - ∫ w, rowExt w (some none) ∂Q)
        * (rowExt z (some none) - ∫ w, rowExt w (some none) ∂Q) ∂Q) = popVarY Q := by
      unfold popVarY popMeanY
      simp only [sq]
      rfl
    rw [hv, Real.sq_sqrt (popVarY_nonneg Q)] at h2
    refine h2.congr fun n => ?_
    simp only [Function.comp_apply, sy, ssd_eq_sqrt_covCols]
    rfl
  · refine tendsto_matrix_of_entries fun o₁ o₂ => ?_
    have h := tendsto_smean_mom Q P Z hA8a hω (Option.map some o₁) (Option.map some o₂)
    have hl : popGamma Q o₁ o₂ = ∫ z, rowExt z (Option.map some o₁) * rowExt z (Option.map some o₂) ∂Q := by
      simp only [popGamma, Matrix.of_apply, popZ_eq_rowExt]
    rw [hl]
    refine h.congr fun n => ?_
    simp only [sampleGammaUniv, Matrix.of_apply, smean]
    congr 1
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [popZ_eq_rowExt (prefixData Z n ω i) o₁, popZ_eq_rowExt (prefixData Z n ω i) o₂]

/-! ## Rayleigh-quotient tools for `λ_min` -/

theorem abs_mul_le_dot {ι : Type*} [Fintype ι] (w : ι → ℝ) (i j : ι) : |w i * w j| ≤ w ⬝ᵥ w := by
  have hi : w i * w i ≤ w ⬝ᵥ w :=
    Finset.single_le_sum (f := fun l => w l * w l) (fun l _ => mul_self_nonneg (w l)) (Finset.mem_univ i)
  have hj : w j * w j ≤ w ⬝ᵥ w :=
    Finset.single_le_sum (f := fun l => w l * w l) (fun l _ => mul_self_nonneg (w l)) (Finset.mem_univ j)
  rw [abs_mul]
  have h1 : |w i| * |w i| = w i * w i := abs_mul_abs_self (w i)
  have h2 : |w j| * |w j| = w j * w j := abs_mul_abs_self (w j)
  nlinarith [sq_nonneg (|w i| - |w j|)]

/-- `|wᵀ A w| ≤ (∑ |A_ij|) wᵀw`. -/
theorem abs_quad_le {ι : Type*} [Fintype ι] (A : Matrix ι ι ℝ) (w : ι → ℝ) :
    |w ⬝ᵥ A *ᵥ w| ≤ (∑ i, ∑ j, |A i j|) * (w ⬝ᵥ w) := by
  have e : w ⬝ᵥ A *ᵥ w = ∑ i, ∑ j, A i j * (w i * w j) := by
    simp only [dotProduct, Matrix.mulVec, Finset.mul_sum]
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
    ring
  rw [e, Finset.sum_mul]
  refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i _ => ?_)
  rw [Finset.sum_mul]
  refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun j _ => ?_)
  rw [abs_mul]
  exact mul_le_mul_of_nonneg_left (abs_mul_le_dot w i j) (abs_nonneg _)

/-- Entrywise perturbation of `λ_min` at the level of quadratic forms:
`(λ_min(M) - ∑ |A_ij - M_ij|) wᵀw ≤ wᵀ A w` for symmetric `M`. -/
theorem quad_ge_of_near {ι : Type*} [Fintype ι] [DecidableEq ι] [Nonempty ι] (M A : Matrix ι ι ℝ)
    (hM : M.IsHermitian) (w : ι → ℝ) :
    (lambdaMin M - ∑ i, ∑ j, |A i j - M i j|) * (w ⬝ᵥ w) ≤ w ⬝ᵥ A *ᵥ w := by
  have h1 := (le_lambdaMin_iff hM (lambdaMin M)).mp le_rfl w
  have h2 := abs_quad_le (A - M) w
  simp only [Matrix.sub_apply] at h2
  have e : w ⬝ᵥ A *ᵥ w = w ⬝ᵥ M *ᵥ w + w ⬝ᵥ (A - M) *ᵥ w := by
    rw [Matrix.sub_mulVec, dotProduct_sub]
    ring
  rw [e, sub_mul]
  linarith [(abs_le.mp h2).1]

/-- A Rayleigh lower bound gives a lower bound on `λ_min` (no symmetry needed). -/
theorem le_lambdaMin_of_quad {ι : Type*} [Fintype ι] [DecidableEq ι] [Nonempty ι] (C : Matrix ι ι ℝ) (g : ℝ)
    (h : ∀ w : ι → ℝ, g * (w ⬝ᵥ w) ≤ w ⬝ᵥ C *ᵥ w) : g ≤ lambdaMin C := by
  have : Nonempty {w : ι → ℝ // w ≠ 0} := by
    refine ⟨⟨fun _ => 1, fun h0 => ?_⟩⟩
    have := congrFun h0 (Classical.arbitrary ι)
    simp at this
  unfold lambdaMin
  exact le_ciInf fun w => (le_div_iff₀ (dot_self_pos' w.2)).mpr (h w.1)

theorem tendsto_sum_abs_sub {ι m : Type*} [Fintype m] {l : Filter ι} {A : ι → Matrix m m ℝ}
    {M : Matrix m m ℝ} (h : ∀ i j, Tendsto (fun t => A t i j) l (𝓝 (M i j))) :
    Tendsto (fun t => ∑ i, ∑ j, |A t i j - M i j|) l (𝓝 0) := by
  have h2 := tendsto_finsetSum (Finset.univ : Finset m) fun i _ =>
    tendsto_finsetSum (Finset.univ : Finset m) fun j _ => ((h i j).sub_const (M i j)).abs
  simpa using h2

/-- If `A_t → M` entrywise and `λ_min(M) > 0`, then eventually `wᵀ A_t w ≥ λ_min(M)/2 · wᵀw` for all `w`. -/
theorem eventually_quad_ge {ι m : Type*} [Fintype m] [DecidableEq m] [Nonempty m] {l : Filter ι}
    {A : ι → Matrix m m ℝ} {M : Matrix m m ℝ} (hM : M.IsHermitian) (hpos : 0 < lambdaMin M)
    (h : ∀ i j, Tendsto (fun t => A t i j) l (𝓝 (M i j))) :
    ∀ᶠ t in l, ∀ w : m → ℝ, lambdaMin M / 2 * (w ⬝ᵥ w) ≤ w ⬝ᵥ A t *ᵥ w := by
  have h1 := (tendsto_sum_abs_sub h).eventually (gt_mem_nhds (half_pos hpos))
  filter_upwards [h1] with t ht w
  have h2 := quad_ge_of_near M (A t) hM w
  have hw : 0 ≤ w ⬝ᵥ w := Finset.sum_nonneg fun i _ => mul_self_nonneg (w i)
  nlinarith

/-- `pad(w)ᵀ M pad(w) = wᵀ M_{e,e} w`. -/
theorem pad_quad {κ₁ κ₂ : Type*} [Fintype κ₁] [Fintype κ₂] [DecidableEq κ₂] {e : κ₁ → κ₂}
    (he : Function.Injective e) (M : Matrix κ₂ κ₂ ℝ) (w : κ₁ → ℝ) :
    padVec e w ⬝ᵥ M *ᵥ padVec e w = w ⬝ᵥ (M.submatrix e e) *ᵥ w := by
  rw [pad_mulVec he]
  simp only [dotProduct]
  rw [sum_pad he w (fun j t => t * (M.submatrix id e *ᵥ w) j) (fun j => zero_mul _)]
  rfl

/-! ## Sample correlation matrix and `G_𝒞` -/

/-- The sample correlation matrix `D̂⁻¹ Σ̂ D̂⁻¹`. -/
def sampleCorrX {n k : ℕ} (D : Data n k) : Matrix (Fin k) (Fin k) ℝ :=
  Matrix.of fun j l => sampleCovX D j l / (dcol D j * dcol D l)

theorem dcol_eq_sqrt {n k : ℕ} (D : Data n k) (j : Fin k) : dcol D j = Real.sqrt (sampleCovX D j j) :=
  ssd_eq_sqrt_covCols (xcol D j)

theorem sy_eq_sqrt {n k : ℕ} (D : Data n k) :
    sy D = Real.sqrt (covCols (yraw D) (yraw D)) :=
  ssd_eq_sqrt_covCols (yraw D)

theorem covCols_self_nonneg {n : ℕ} (hn : 1 ≤ n) (u : Fin n → ℝ) : 0 ≤ covCols u u := by
  unfold covCols
  have : (1 : ℝ) ≤ n := by exact_mod_cast hn
  exact div_nonneg (Finset.sum_nonneg fun i _ => mul_self_nonneg _) (by linarith)

/-- `d̂_j² = Σ̂_jj` (for `n ≥ 1`). -/
theorem dcol_sq_eq {n k : ℕ} (hn : 1 ≤ n) (D : Data n k) (j : Fin k) :
    dcol D j ^ 2 = sampleCovX D j j := by
  rw [dcol_eq_sqrt]
  exact Real.sq_sqrt (covCols_self_nonneg hn (xcol D j))

/-- `G_𝒞 = (n - 1) R̂` entrywise (for `n ≥ 2`). -/
theorem gram_apply_eq {n k : ℕ} (hn : 2 ≤ n) (D : Data n k) (S : Finset (Fin k)) (a b : S) :
    gram D S a b = ((n : ℝ) - 1) * sampleCorrX D a.1 b.1 := by
  have hn1 : (n : ℝ) - 1 ≠ 0 := by
    have : (2 : ℝ) ≤ n := by exact_mod_cast hn
    linarith
  simp only [gram, sampleCorrX, sampleCovX, Matrix.of_apply, Xstd]
  have e : ∀ i : Fin n, (xcol D a.1 i - xbar D a.1) / dcol D a.1 * ((xcol D b.1 i - xbar D b.1) / dcol D b.1)
      = (xcol D a.1 i - xbar D a.1) * (xcol D b.1 i - xbar D b.1) / (dcol D a.1 * dcol D b.1) :=
    fun i => div_mul_div_comm _ _ _ _
  simp only [e]
  rw [← Finset.sum_div]
  field_simp

theorem gram_univ_quad {n k : ℕ} (hn : 2 ≤ n) (D : Data n k) (w : ↥(Finset.univ : Finset (Fin k)) → ℝ) :
    w ⬝ᵥ gram D Finset.univ *ᵥ w
      = ((n : ℝ) - 1) * (padVec Subtype.val w ⬝ᵥ sampleCorrX D *ᵥ padVec Subtype.val w) := by
  rw [pad_quad Subtype.val_injective]
  have hG : gram D Finset.univ = ((n : ℝ) - 1) • (sampleCorrX D).submatrix Subtype.val Subtype.val := by
    ext a b
    rw [Matrix.smul_apply, Matrix.submatrix_apply, smul_eq_mul, gram_apply_eq hn]
  rw [hG, Matrix.smul_mulVec, dotProduct_smul, smul_eq_mul]

/-- `Z_𝒞 = (popZ x_i)_i`, the full design with intercept, indexed by `Option (Fin k)`. -/
def ZmatUniv {n k : ℕ} (D : Data n k) : Matrix (Fin n) (Option (Fin k)) ℝ :=
  Matrix.of fun i o => popZ (D i).1 o

theorem Zmat_eq_submatrix {n k : ℕ} (D : Data n k) (S : Finset (Fin k)) :
    Zmat D S = (ZmatUniv D).submatrix id (Option.map Subtype.val) := by
  ext i o
  cases o <;> rfl

theorem sampleGammaUniv_eq {n k : ℕ} (D : Data n k) :
    sampleGammaUniv D = (1 / (n : ℝ)) • ((ZmatUniv D)ᵀ * ZmatUniv D) := by
  ext o₁ o₂
  simp only [sampleGammaUniv, ZmatUniv, Matrix.of_apply, Matrix.smul_apply, Matrix.mul_apply,
    Matrix.transpose_apply, smul_eq_mul]
  rw [one_div, inv_mul_eq_div]

/-- Padding: `vᵀ (n⁻¹ Z_Sᵀ Z_S) v = pad(v)ᵀ (n⁻¹ Z_𝒞ᵀ Z_𝒞) pad(v)`. -/
theorem sampleGamma_quad {n k : ℕ} (D : Data n k) (S : Finset (Fin k)) (v : Option S → ℝ) :
    v ⬝ᵥ sampleGamma D S *ᵥ v
      = padVec (Option.map Subtype.val) v ⬝ᵥ sampleGammaUniv D *ᵥ padVec (Option.map Subtype.val) v := by
  have he : Function.Injective (Option.map (Subtype.val : S → Fin k)) :=
    Option.map_injective Subtype.val_injective
  rw [sampleGammaUniv_eq, Matrix.smul_mulVec, dotProduct_smul, quad_G, pad_mulVec he,
    ← Zmat_eq_submatrix, sampleGamma, Matrix.smul_mulVec, dotProduct_smul, quad_G]

/-! ## Part (a) -/

theorem pos_of_nonneg_of_sq_gt {x c : ℝ} (hx : 0 ≤ x) (hc : 0 < c) (h : c < x ^ 2) : 0 < x := by
  rcases hx.lt_or_eq with h1 | h1
  · exact h1
  · rw [← h1] at h
    norm_num at h
    linarith

theorem tendsto_sampleCovX_apply {k : ℕ} {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ))
    (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (hA8a : FixedCandA8a k Q P Z) {ω : Ω}
    (hω : ω ∈ Omega0 Q P Z hA8a) (j l : Fin k) :
    Tendsto (fun n => sampleCovX (prefixData Z n ω) j l) atTop (𝓝 (popCovX Q j l)) :=
  tendsto_pi_nhds.1 (tendsto_pi_nhds.1 (lemma_F2_lim Q P Z hA8a hω).2.2.1 j) l

theorem tendsto_dcol {k : ℕ} {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ))
    (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (hA8a : FixedCandA8a k Q P Z) {ω : Ω}
    (hω : ω ∈ Omega0 Q P Z hA8a) (j : Fin k) :
    Tendsto (fun n => dcol (prefixData Z n ω) j) atTop (𝓝 (Real.sqrt (popCovX Q j j))) := by
  refine ((Real.continuous_sqrt.tendsto _).comp (tendsto_sampleCovX_apply Q P Z hA8a hω j j)).congr
    fun _ => ?_
  exact (dcol_eq_sqrt _ j).symm

theorem tendsto_sampleCorrX_apply {k : ℕ} {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ))
    (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (hA8a : FixedCandA8a k Q P Z) {ω : Ω}
    (hω : ω ∈ Omega0 Q P Z hA8a) (j l : Fin k) :
    Tendsto (fun n => sampleCorrX (prefixData Z n ω) j l) atTop (𝓝 (popCorrX Q j l)) := by
  have hQ := PopA8.of_A8a k Q P Z hA8a
  have hj := Real.sqrt_pos.mpr (popCovX_diag_pos Q hQ j)
  have hl := Real.sqrt_pos.mpr (popCovX_diag_pos Q hQ l)
  have h := (tendsto_sampleCovX_apply Q P Z hA8a hω j l).div
    ((tendsto_dcol Q P Z hA8a hω j).mul (tendsto_dcol Q P Z hA8a hω l)) (mul_pos hj hl).ne'
  have e : popCorrX Q j l = popCovX Q j l / (Real.sqrt (popCovX Q j j) * Real.sqrt (popCovX Q l l)) := by
    simp only [popCorrX, Matrix.of_apply]
    rw [Real.sqrt_mul (popCovX_diag_pos Q hQ j).le]
  rw [e]
  exact h

theorem tendsto_sampleGammaUniv_apply {k : ℕ} {Ω : Type*} [MeasurableSpace Ω]
    (Q : Measure ((Fin k → ℝ) × ℝ)) (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ)
    (hA8a : FixedCandA8a k Q P Z) {ω : Ω} (hω : ω ∈ Omega0 Q P Z hA8a) (o₁ o₂ : Option (Fin k)) :
    Tendsto (fun n => sampleGammaUniv (prefixData Z n ω) o₁ o₂) atTop (𝓝 (popGamma Q o₁ o₂)) :=
  tendsto_pi_nhds.1 (tendsto_pi_nhds.1 (lemma_F2_lim Q P Z hA8a hω).2.2.2.2.2 o₁) o₂

theorem tendsto_sub_one_atTop : Tendsto (fun n : ℕ => (n : ℝ) - 1) atTop atTop :=
  (tendsto_atTop_add_const_right _ (-1 : ℝ) tendsto_natCast_atTop_atTop).congr fun _ =>
    (sub_eq_add_neg _ _).symm

/-- **Lemma `A3:F2`(a).** On `Ω₀`, from some `N₀(ω)` on, every index is regular, `d̂_j² ∈ [Σ_jj/2, 2Σ_jj]`,
`s_y² ∈ [τ_y²/2, 2τ_y²]`, `λ_min(G_𝒞) ≥ (n-1) λ_min(R)/2 ≥ 1`, and
`λ_min(n⁻¹ 𝕫_Sᵀ 𝕫_S) ≥ λ_min(Γ)/2` for every `S ⊆ 𝒞`. -/
theorem lemma_F2_a {k : ℕ} {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ))
    (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (hA8a : FixedCandA8a k Q P Z) {ω : Ω}
    (hω : ω ∈ Omega0 Q P Z hA8a) :
    ∃ N0 : ℕ, ∀ n : ℕ, N0 ≤ n →
      IsRegular (prefixData Z n ω) ∧
      (∀ j : Fin k, popCovX Q j j / 2 ≤ dcol (prefixData Z n ω) j ^ 2 ∧
        dcol (prefixData Z n ω) j ^ 2 ≤ 2 * popCovX Q j j) ∧
      (popVarY Q / 2 ≤ sy (prefixData Z n ω) ^ 2 ∧ sy (prefixData Z n ω) ^ 2 ≤ 2 * popVarY Q) ∧
      ((n : ℝ) - 1) * lambdaMin (popCorrX Q) / 2 ≤ lambdaMin (gram (prefixData Z n ω) Finset.univ) ∧
      1 ≤ lambdaMin (gram (prefixData Z n ω) Finset.univ) ∧
      ∀ S : Finset (Fin k),
        lambdaMin (popGamma Q) / 2 ≤ lambdaMin (sampleGamma (prefixData Z n ω) S) := by
  have hQ := PopA8.of_A8a k Q P Z hA8a
  have hk := hA8a.k_ge_two
  have hk0 : 0 < k := by omega
  have : Nonempty (Fin k) := ⟨⟨0, hk0⟩⟩
  have hR := lambdaMin_popCorrX_pos Q hQ hk0
  have hG := lambdaMin_popGamma_pos Q hQ
  have hτ := popVarY_pos Q hQ
  -- eventualities
  have E1 : ∀ᶠ n : ℕ in atTop, max 4 (2 * k) ≤ n := eventually_ge_atTop _
  have E1' : ∀ᶠ n : ℕ in atTop, 1 + 2 / lambdaMin (popCorrX Q) ≤ (n : ℝ) :=
    tendsto_natCast_atTop_atTop.eventually_ge_atTop _
  have E2 : ∀ᶠ n : ℕ in atTop, ∀ j : Fin k,
      popCovX Q j j / 2 < dcol (prefixData Z n ω) j ^ 2 ∧
        dcol (prefixData Z n ω) j ^ 2 < 2 * popCovX Q j j := by
    refine eventually_all.2 fun j => ?_
    have hpos := popCovX_diag_pos Q hQ j
    have h := (tendsto_dcol Q P Z hA8a hω j).pow 2
    rw [Real.sq_sqrt hpos.le] at h
    exact h.eventually (Ioo_mem_nhds (by linarith) (by linarith))
  have E3 : ∀ᶠ n : ℕ in atTop,
      popVarY Q / 2 < sy (prefixData Z n ω) ^ 2 ∧ sy (prefixData Z n ω) ^ 2 < 2 * popVarY Q :=
    (lemma_F2_lim Q P Z hA8a hω).2.2.2.2.1.eventually (Ioo_mem_nhds (by linarith) (by linarith))
  have E4 : ∀ᶠ n : ℕ in atTop, ∀ w : Fin k → ℝ, lambdaMin (popCorrX Q) / 2 * (w ⬝ᵥ w) ≤
      w ⬝ᵥ sampleCorrX (prefixData Z n ω) *ᵥ w :=
    eventually_quad_ge (isHermitian_of_transpose_eq (popCorrX_transpose Q)) hR
      (tendsto_sampleCorrX_apply Q P Z hA8a hω)
  have E5 : ∀ᶠ n : ℕ in atTop, ∀ V : Option (Fin k) → ℝ, lambdaMin (popGamma Q) / 2 * (V ⬝ᵥ V) ≤
      V ⬝ᵥ sampleGammaUniv (prefixData Z n ω) *ᵥ V :=
    eventually_quad_ge (popGamma_symm Q) hG (tendsto_sampleGammaUniv_apply Q P Z hA8a hω)
  obtain ⟨N0, hN0⟩ := eventually_atTop.mp ((((E1.and E1').and E2).and E3).and (E4.and E5))
  refine ⟨N0, fun n hn => ?_⟩
  obtain ⟨⟨⟨⟨e1, e1'⟩, e2⟩, e3⟩, e4, e5⟩ := hN0 n hn
  have hn4 : 4 ≤ n := le_trans (le_max_left _ _) e1
  have hn2 : 2 ≤ n := by omega
  have hnR : (2 : ℝ) ≤ n := by exact_mod_cast hn2
  have hsy : 0 < sy (prefixData Z n ω) :=
    pos_of_nonneg_of_sq_gt (Real.sqrt_nonneg _) (half_pos hτ) e3.1
  have hd : ∀ j, 0 < dcol (prefixData Z n ω) j := fun j =>
    pos_of_nonneg_of_sq_gt (Real.sqrt_nonneg _) (half_pos (popCovX_diag_pos Q hQ j)) (e2 j).1
  have hgram : ((n : ℝ) - 1) * lambdaMin (popCorrX Q) / 2 ≤
      lambdaMin (gram (prefixData Z n ω) Finset.univ) := by
    have : Nonempty (Finset.univ : Finset (Fin k)) := ⟨⟨⟨0, hk0⟩, Finset.mem_univ _⟩⟩
    refine le_lambdaMin_of_quad _ _ fun w => ?_
    rw [gram_univ_quad hn2, ← pad_dot Subtype.val_injective w]
    have h := e4 (padVec Subtype.val w)
    have hn1 : (0 : ℝ) ≤ (n : ℝ) - 1 := by linarith
    calc ((n : ℝ) - 1) * lambdaMin (popCorrX Q) / 2 * (padVec Subtype.val w ⬝ᵥ padVec Subtype.val w)
        = ((n : ℝ) - 1) * (lambdaMin (popCorrX Q) / 2 *
            (padVec Subtype.val w ⬝ᵥ padVec Subtype.val w)) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_left h hn1
  refine ⟨⟨e1, hsy, hd⟩, fun j => ⟨(e2 j).1.le, (e2 j).2.le⟩, ⟨e3.1.le, e3.2.le⟩, hgram, ?_, ?_⟩
  · refine le_trans ?_ hgram
    have h1 : 2 / lambdaMin (popCorrX Q) ≤ (n : ℝ) - 1 := by linarith
    have h2 := mul_le_mul_of_nonneg_right h1 hR.le
    rw [div_mul_cancel₀ _ hR.ne'] at h2
    linarith
  · intro S
    refine le_lambdaMin_of_quad _ _ fun v => ?_
    rw [sampleGamma_quad, ← pad_dot (Option.map_injective Subtype.val_injective) v]
    exact e5 _

/-! ## Part (b) -/

/-- **Least squares with an intercept (Schur form).** For `n ≥ 2`, positive scales on `S` and invertible `Σ̂_S`:
`RSS_S = (n - 1)(s_y² - ĉ_{Sy}ᵀ Σ̂_S⁻¹ ĉ_{Sy})`. -/
theorem rssRaw_eq_schur {n k : ℕ} (D : Data n k) (S : Finset (Fin k)) (hn : 2 ≤ n)
    (hd : ∀ j ∈ S, 0 < dcol D j) (hdet : IsUnit (sampleCovXS D S).det) :
    rssRaw D S = ((n : ℝ) - 1) *
      (sy D ^ 2 - sampleCovXSy D S ⬝ᵥ (sampleCovXS D S)⁻¹ *ᵥ sampleCovXSy D S) := by
  have hn1 : (n : ℝ) - 1 ≠ 0 := by
    have : (2 : ℝ) ≤ n := by exact_mod_cast hn
    linarith
  set β := (sampleCovXS D S)⁻¹ *ᵥ sampleCovXSy D S with hβ
  have hSβ : sampleCovXS D S *ᵥ β = sampleCovXSy D S := by
    rw [hβ, Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv _ hdet, Matrix.one_mulVec]
  set θ₀ : S → ℝ := fun j => dcol D j.1 * β j with hθ₀
  have hAθ : ∀ i, (Aof D S *ᵥ θ₀) i = ∑ j : S, (xcol D j.1 i - xbar D j.1) * β j := by
    intro i
    rw [Aof_mulVec_apply]
    refine Finset.sum_congr rfl fun j _ => ?_
    have := (hd j.1 j.2).ne'
    simp only [Xstd, hθ₀]
    field_simp
  have hcol : ∀ l : S,
      ∑ i, (ycVec D i - (Aof D S *ᵥ θ₀) i) * (xcol D l.1 i - xbar D l.1) = 0 := by
    intro l
    have h1 := congrFun hSβ l
    simp only [Matrix.mulVec, dotProduct, sampleCovXS, sampleCovXSy, sampleCovX, sampleCovXY,
      Matrix.submatrix_apply, Matrix.of_apply] at h1
    have h2 : ∑ j : S, (∑ i, (xcol D l.1 i - xbar D l.1) * (xcol D j.1 i - xbar D j.1)) * β j
        = ∑ i, (xcol D l.1 i - xbar D l.1) * (yraw D i - ybar D) := by
      have e : ∑ j : S, (∑ i, (xcol D l.1 i - xbar D l.1) * (xcol D j.1 i - xbar D j.1)) /
          ((n : ℝ) - 1) * β j
          = (∑ j : S, (∑ i, (xcol D l.1 i - xbar D l.1) * (xcol D j.1 i - xbar D j.1)) * β j) /
            ((n : ℝ) - 1) := by
        rw [Finset.sum_div]
        refine Finset.sum_congr rfl fun j _ => ?_
        ring
      rw [e] at h1
      exact (div_left_inj' hn1).mp h1
    have e1 : ∑ i, (ycVec D i - (Aof D S *ᵥ θ₀) i) * (xcol D l.1 i - xbar D l.1)
        = ∑ i, (xcol D l.1 i - xbar D l.1) * (yraw D i - ybar D)
          - ∑ j : S, (∑ i, (xcol D l.1 i - xbar D l.1) * (xcol D j.1 i - xbar D j.1)) * β j := by
      have hpt : ∀ i, (ycVec D i - (Aof D S *ᵥ θ₀) i) * (xcol D l.1 i - xbar D l.1)
          = (xcol D l.1 i - xbar D l.1) * (yraw D i - ybar D)
            - ∑ j : S, (xcol D l.1 i - xbar D l.1) * (xcol D j.1 i - xbar D j.1) * β j := by
        intro i
        rw [hAθ, sub_mul, Finset.sum_mul]
        simp only [ycVec]
        congr 1
        · ring
        · exact Finset.sum_congr rfl fun j _ => by ring
      rw [Finset.sum_congr rfl fun i _ => hpt i, Finset.sum_sub_distrib, Finset.sum_comm]
      congr 1
      exact Finset.sum_congr rfl fun j _ => (Finset.sum_mul _ _ _).symm
    rw [e1, h2, sub_self]
  have horth : ∀ θ : S → ℝ, (ycVec D - Aof D S *ᵥ θ₀) ⬝ᵥ (Aof D S *ᵥ θ) = 0 := by
    intro θ
    simp only [dotProduct, Pi.sub_apply, Aof_mulVec_apply D S θ, Finset.mul_sum]
    rw [Finset.sum_comm]
    refine Finset.sum_eq_zero fun l _ => ?_
    calc ∑ i, (ycVec D i - (Aof D S *ᵥ θ₀) i) * (Xstd D i l.1 * θ l)
        = θ l / dcol D l.1 * ∑ i, (ycVec D i - (Aof D S *ᵥ θ₀) i) * (xcol D l.1 i - xbar D l.1) := by
          rw [Finset.mul_sum]
          refine Finset.sum_congr rfl fun i _ => ?_
          simp only [Xstd]
          ring
      _ = 0 := by rw [hcol l, mul_zero]
  have hP : colProj (Aof D S) *ᵥ ycVec D = Aof D S *ᵥ θ₀ :=
    colProj_mulVec_eq_of_orth _ _ _ horth
  have hsy : ycVec D ⬝ᵥ ycVec D = ((n : ℝ) - 1) * sy D ^ 2 := by
    rw [sy_eq_sqrt, Real.sq_sqrt (covCols_self_nonneg (by omega) (yraw D))]
    unfold covCols
    field_simp
    simp only [dotProduct, ycVec, ybar, sq]
  have hc : (Aof D S *ᵥ θ₀) ⬝ᵥ ycVec D = ((n : ℝ) - 1) * (sampleCovXSy D S ⬝ᵥ β) := by
    simp only [dotProduct, hAθ, Finset.sum_mul]
    rw [Finset.sum_comm, Finset.mul_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    simp only [sampleCovXSy, sampleCovXY]
    have e : ((n : ℝ) - 1) * ((∑ i, (xcol D j.1 i - xbar D j.1) * (yraw D i - ybar D)) /
        ((n : ℝ) - 1) * β j) = (∑ i, (xcol D j.1 i - xbar D j.1) * (yraw D i - ybar D)) * β j := by
      field_simp
    rw [e, Finset.sum_mul]
    refine Finset.sum_congr rfl fun i _ => ?_
    simp only [ycVec]
    ring
  unfold rssRaw
  rw [hP]
  have e : (ycVec D - Aof D S *ᵥ θ₀) ⬝ᵥ (ycVec D - Aof D S *ᵥ θ₀)
      = ycVec D ⬝ᵥ ycVec D - (Aof D S *ᵥ θ₀) ⬝ᵥ ycVec D
        - (ycVec D - Aof D S *ᵥ θ₀) ⬝ᵥ (Aof D S *ᵥ θ₀) := by
    simp only [sub_dotProduct, dotProduct_sub]
    try ring
  rw [e, horth θ₀, hsy, hc]
  ring

/-- `RSS_∅ = (n - 1) s_y²` (for `n ≥ 2`). -/
theorem rssRaw_empty {n k : ℕ} (D : Data n k) (hn : 2 ≤ n) :
    rssRaw D ∅ = ((n : ℝ) - 1) * sy D ^ 2 := by
  rw [rssRaw_eq_schur D ∅ hn (fun j hj => absurd hj (Finset.notMem_empty j))
    (by rw [Matrix.det_isEmpty]; exact isUnit_one)]
  simp [dotProduct]

theorem tendsto_sampleCovXS {k : ℕ} {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ))
    (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (hA8a : FixedCandA8a k Q P Z) {ω : Ω}
    (hω : ω ∈ Omega0 Q P Z hA8a) (S : Finset (Fin k)) :
    Tendsto (fun n => sampleCovXS (prefixData Z n ω) S) atTop (𝓝 (popCovXS Q S)) :=
  tendsto_matrix_of_entries fun a b => tendsto_sampleCovX_apply Q P Z hA8a hω a.1 b.1

theorem tendsto_sampleCovXSy {k : ℕ} {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ))
    (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (hA8a : FixedCandA8a k Q P Z) {ω : Ω}
    (hω : ω ∈ Omega0 Q P Z hA8a) (S : Finset (Fin k)) :
    Tendsto (fun n => sampleCovXSy (prefixData Z n ω) S) atTop (𝓝 (popCovXSy Q S)) :=
  tendsto_pi_nhds.2 fun a => tendsto_pi_nhds.1 (lemma_F2_lim Q P Z hA8a hω).2.2.2.1 a.1

/-- Continuity of the inverse at `Σ_S ≻ 0`. -/
theorem tendsto_inv_popCovXS {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (hQ : PopA8 Q)
    (S : Finset (Fin k)) {A : ℕ → Matrix S S ℝ} (hA : Tendsto A atTop (𝓝 (popCovXS Q S))) :
    Tendsto (fun n => (A n)⁻¹) atTop (𝓝 (popCovXS Q S)⁻¹) := by
  have hc : ContinuousAt Ring.inverse (popCovXS Q S).det := by
    rw [Ring.inverse_eq_inv']
    exact continuousAt_inv₀ (popCovXS_posDef Q hQ S).det_pos.ne'
  exact (continuousAt_matrix_inv _ hc).tendsto.comp hA

/-- **Lemma `A3:F2`(b).** On `Ω₀`, for every `S ⊆ 𝒞`: `RSS_S/(n-1) → σ_S²`, `RSS^std_S/(n-1) → 1 - ρ_S²`,
`Q_S/(n-1) → 1 - ρ_S²`. -/
theorem lemma_F2_b {k : ℕ} {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ))
    (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (hA8a : FixedCandA8a k Q P Z) {ω : Ω}
    (hω : ω ∈ Omega0 Q P Z hA8a) (S : Finset (Fin k)) :
    Tendsto (fun n => rssRaw (prefixData Z n ω) S / ((n : ℝ) - 1)) atTop (𝓝 (sigma2S Q S)) ∧
    Tendsto (fun n => rssStd (prefixData Z n ω) S / ((n : ℝ) - 1)) atTop (𝓝 (1 - rho2S Q S)) ∧
    Tendsto (fun n => QS (prefixData Z n ω) S / ((n : ℝ) - 1)) atTop (𝓝 (1 - rho2S Q S)) := by
  have hQ := PopA8.of_A8a k Q P Z hA8a
  have hτ := popVarY_pos Q hQ
  have hSS := tendsto_sampleCovXS Q P Z hA8a hω S
  have hcS := tendsto_sampleCovXSy Q P Z hA8a hω S
  have hsy2 := (lemma_F2_lim Q P Z hA8a hω).2.2.2.2.1
  have hinv := tendsto_inv_popCovXS Q hQ S hSS
  have hquad : Tendsto (fun n => sampleCovXSy (prefixData Z n ω) S ⬝ᵥ
      (sampleCovXS (prefixData Z n ω) S)⁻¹ *ᵥ sampleCovXSy (prefixData Z n ω) S) atTop
      (𝓝 (popCovXSy Q S ⬝ᵥ betaS Q S)) := by
    have hF : Continuous fun p : (S → ℝ) × Matrix S S ℝ => p.1 ⬝ᵥ p.2 *ᵥ p.1 :=
      continuous_fst.dotProduct (continuous_snd.matrix_mulVec continuous_fst)
    exact (hF.tendsto (popCovXSy Q S, (popCovXS Q S)⁻¹)).comp (hcS.prodMk_nhds hinv)
  have hdetT : Tendsto (fun n => (sampleCovXS (prefixData Z n ω) S).det) atTop
      (𝓝 (popCovXS Q S).det) :=
    ((continuous_id.matrix_det).tendsto _).comp hSS
  have Edet := hdetT.eventually_ne (popCovXS_posDef Q hQ S).det_pos.ne'
  obtain ⟨N0, hN0⟩ := lemma_F2_a Q P Z hA8a hω
  have Ereg : ∀ᶠ n : ℕ in atTop, N0 ≤ n := eventually_ge_atTop N0
  have hraw : Tendsto (fun n => rssRaw (prefixData Z n ω) S / ((n : ℝ) - 1)) atTop (𝓝 (sigma2S Q S)) := by
    rw [sigma2S_eq Q hQ S]
    refine (hsy2.sub hquad).congr' ?_
    filter_upwards [Edet, Ereg] with n hdet hn
    obtain ⟨hreg, -⟩ := hN0 n hn
    have hn2 : 2 ≤ n := le_trans (by omega) (le_trans (le_max_left _ _) hreg.1)
    have hn1 : (n : ℝ) - 1 ≠ 0 := by
      have : (2 : ℝ) ≤ n := by exact_mod_cast hn2
      linarith
    rw [rssRaw_eq_schur _ S hn2 (fun j _ => hreg.2.2 j) (isUnit_iff_ne_zero.mpr hdet)]
    field_simp
  have hstd : Tendsto (fun n => rssStd (prefixData Z n ω) S / ((n : ℝ) - 1)) atTop
      (𝓝 (1 - rho2S Q S)) := by
    rw [one_sub_rho2S]
    refine (hraw.div hsy2 hτ.ne').congr fun n => ?_
    simp only [Pi.div_apply]
    rw [rssStd_eq]
    ring
  refine ⟨hraw, hstd, ?_⟩
  have h2 : Tendsto (fun n : ℕ => 2 / ((n : ℝ) - 1)) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop tendsto_sub_one_atTop
  have hup := hstd.add h2
  rw [add_zero] at hup
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hstd hup ?_ ?_
  · filter_upwards [Ereg] with n hn
    obtain ⟨hreg, -, -, -, hl, -⟩ := hN0 n hn
    have hn1 : (0 : ℝ) < (n : ℝ) - 1 := by
      have : (4 : ℝ) ≤ n := by exact_mod_cast le_trans (le_max_left _ _) hreg.1
      linarith
    exact div_le_div_of_nonneg_right (lemma_F1_iii hreg hA8a.k_ge_two hl S).1 hn1.le
  · filter_upwards [Ereg] with n hn
    obtain ⟨hreg, -, -, -, hl, -⟩ := hN0 n hn
    have hn1 : (0 : ℝ) < (n : ℝ) - 1 := by
      have : (4 : ℝ) ≤ n := by exact_mod_cast le_trans (le_max_left _ _) hreg.1
      linarith
    rw [← add_div]
    exact div_le_div_of_nonneg_right (lemma_F1_iii hreg hA8a.k_ge_two hl S).2 hn1.le

/-! ## Part (c) -/

/-- **Lemma `A3:F2`(c).** On `Ω₀`, for every `S ⊆ 𝒞` and every matrix sequence `E_n → 0`:
`(Σ̂_S + E_n)⁻¹ ĉ_{Sy} → β^S`. (Neither symmetry of `E_n` nor `S ≠ ∅` is needed.) -/
theorem lemma_F2_c {k : ℕ} {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ))
    (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (hA8a : FixedCandA8a k Q P Z) {ω : Ω}
    (hω : ω ∈ Omega0 Q P Z hA8a) (S : Finset (Fin k)) (E : ℕ → Matrix S S ℝ)
    (hE : Tendsto E atTop (𝓝 0)) :
    Tendsto (fun n => (sampleCovXS (prefixData Z n ω) S + E n)⁻¹ *ᵥ
      sampleCovXSy (prefixData Z n ω) S) atTop (𝓝 (betaS Q S)) := by
  have hQ := PopA8.of_A8a k Q P Z hA8a
  have hA : Tendsto (fun n => sampleCovXS (prefixData Z n ω) S + E n) atTop (𝓝 (popCovXS Q S)) := by
    refine tendsto_matrix_of_entries fun a b => ?_
    have h1 := tendsto_sampleCovX_apply Q P Z hA8a hω a.1 b.1
    have h2 : Tendsto (fun n => E n a b) atTop (𝓝 0) := tendsto_pi_nhds.1 (tendsto_pi_nhds.1 hE a) b
    have h3 := h1.add h2
    rw [add_zero] at h3
    exact h3
  have hinv : Tendsto (fun n => (sampleCovXS (prefixData Z n ω) S + E n)⁻¹) atTop
      (𝓝 (popCovXS Q S)⁻¹) := tendsto_inv_popCovXS Q hQ S hA
  have hc := tendsto_sampleCovXSy Q P Z hA8a hω S
  have hF : Continuous fun p : Matrix S S ℝ × (S → ℝ) => p.1 *ᵥ p.2 :=
    continuous_fst.matrix_mulVec continuous_snd
  have hp := hinv.prodMk_nhds hc
  have h : Tendsto ((fun p : Matrix S S ℝ × (S → ℝ) => p.1 *ᵥ p.2) ∘
      fun n => ((sampleCovXS (prefixData Z n ω) S + E n)⁻¹, sampleCovXSy (prefixData Z n ω) S))
      atTop (𝓝 ((popCovXS Q S)⁻¹ *ᵥ popCovXSy Q S)) :=
    (hF.tendsto ((popCovXS Q S)⁻¹, popCovXSy Q S)).comp hp
  exact h

end SmcBvs.ThmM
