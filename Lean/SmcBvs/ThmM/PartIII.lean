import SmcBvs.ThmM.Statement
import SmcBvs.ThmM.PopM0
import SmcBvs.ThmM.ScoreF1
import SmcBvs.ThmM.LimitsF2
import SmcBvs.ThmM.LIL
import SmcBvs.ThmM.PartII
import SmcBvs.ThmS.Summaries

/-!
# Theorem 3 (`thm:mis`), part (iii): selection `Π(S₀^𝒞 ∣ Dₙ^𝒞) → 1` on `Ω⋆ = Ω₀ ∩ Ω₁`

Manuscript: `appendix/A3_thm3.tex` §`A3:sec-iii` (l.459–506), "Proof of (iii)", Steps 1–3.

## Contents
* `colProj_quad_le_div` — the last inequality of Step 1, inverse-free: if `μ wᵀw ≤ ‖A w‖²` for all `w`
  (`μ > 0`), then `uᵀ P_A u ≤ ‖Aᵀ u‖² / μ`.
* `c0C`, `yraw_eq_Zmat_S0C_add_uVec` — `y = α_𝒞 𝟙 + 𝕏_T β^𝒞_T + 𝗎` exactly (`T = S₀^𝒞 = supp β^𝒞`).
* `rssRaw_gain_le` — **eq. `A3:gain`**: on `Ω₀ ∩ Ω₁`, for `S ⊇ T`, eventually
  `RSS_T - RSS_S ≤ (4 (V + 1)/λ_min(Γ)) log log n`.
* `mul_log_le_quarter` — `C log x ≤ x/4 + C (log(4(C+1)) - 1)` for `C ≥ 0`, `x > 0` (absorbs `C_{1,P} log log n`
  into `(1/4) log(n+1)`).
* `tendsto_postModel_zero_of_ssuperset` — **eq. `A3:odds`**: on `Ω₀ ∩ Ω₁`, `Π(S ∣ Dₙ^𝒞) → 0` for every `S ⊋ T`.
* `OmegaStar`, `measurableSet_OmegaStar`, `measure_OmegaStar` — the one event `Ω⋆ = Ω₀ ∩ Ω₁`, `P Ω⋆ = 1`.
* `thm_mis_partIII` — **Theorem `thm:mis`(iii)** (Step 3): on `Ω⋆`, `Π(T ∣ Dₙ^𝒞) → 1`, and for all large `n`,
  `MPM = T` and `T` is the unique highest-probability model.

Route: the paper's, step by step. Step 1 uses `rssRaw_sub_le_proj_Zmat` (`RSS_T - RSS_S ≤ 𝗎ᵀ P_{Z_S} 𝗎`), then
`colProj_quad_le_div` with `μ = n λ_min(Γ)/2` (Lemma `A3:F2`(a)) and Lemma `A3:L`. Step 2 splits `log(π(S)/π(T))` as in
eq. `A3:post` (`log_scoreW`), bounds the prior term by `log c_k`, the determinant term by Lemma `A3:F1`(ii), and the
fit term by `log t ≤ t - 1`, Lemma `A3:F1`(iii), eq. `A3:rss`, eq. `A3:gain`, `s_y² ≥ τ_y²/2`, Lemma `A3:F2`(b) with
Lemma `A3:M0`(c) and `ν ≤ 2(n - 1)` (this is `ν ≤ n` together with `n/(n-1) ≤ 2`). Step 3 sums the finitely many
`Π(S ∣ Dₙ^𝒞) → 0` (Section `A3:sec-ii` for `S ⊉ T`, eq. `A3:odds` for `S ⊋ T`) and applies `(I-4)` item 2
(`TS.hpm_mpm_of_half`).

All hypotheses are explicit binders; no `variable` blocks; no probability/`Fact` instance binders (only `[MeasurableSpace Ω]` and standard algebraic `[Fintype]` on helpers).
-/

noncomputable section
open scoped BigOperators ENNReal Matrix Topology
open MeasureTheory ProbabilityTheory Filter

namespace SmcBvs.ThmM

/-! ## Step 1: the projection bound without inverses -/

/-- If `μ wᵀw ≤ ‖A w‖²` for every `w` (`μ > 0`), then `uᵀ P_A u ≤ ‖Aᵀ u‖² / μ`
(the last inequality of the display of Step 1, written without `(𝕫_Sᵀ 𝕫_S)⁻¹`). -/
theorem colProj_quad_le_div {ι κ : Type*} [Fintype ι] [Fintype κ] (A : Matrix ι κ ℝ) {μ : ℝ}
    (hμ0 : 0 < μ) (hμ : ∀ w : κ → ℝ, μ * (w ⬝ᵥ w) ≤ (A *ᵥ w) ⬝ᵥ (A *ᵥ w)) (u : ι → ℝ) :
    u ⬝ᵥ (colProj A *ᵥ u) ≤ ((Aᵀ *ᵥ u) ⬝ᵥ (Aᵀ *ᵥ u)) / μ := by
  obtain ⟨θ, hθ⟩ := colProj_mulVec_mem A u
  -- `uᵀ P u = ‖P u‖² = ‖A θ‖²`
  have h1 : u ⬝ᵥ (colProj A *ᵥ u) = (A *ᵥ θ) ⬝ᵥ (A *ᵥ θ) := by
    rw [dot_colProj, hθ]
  -- `uᵀ (A θ) = (Aᵀ u)ᵀ θ`
  have h2 : u ⬝ᵥ (A *ᵥ θ) = (Aᵀ *ᵥ u) ⬝ᵥ θ := by
    rw [Matrix.dotProduct_mulVec, Matrix.mulVec_transpose]
  -- `‖A θ‖² = uᵀ (A θ)` (`u - P u ⟂ A θ`)
  have h3 : (A *ᵥ θ) ⬝ᵥ (A *ᵥ θ) = u ⬝ᵥ (A *ᵥ θ) := by
    have h := colProj_orth A u θ
    rw [hθ, sub_dotProduct] at h
    linarith
  have hs : (Aᵀ *ᵥ u) ⬝ᵥ θ = (A *ᵥ θ) ⬝ᵥ (A *ᵥ θ) := by linarith
  -- `0 ≤ ‖Aᵀ u - μ θ‖²`
  have h4 : 0 ≤ (Aᵀ *ᵥ u - μ • θ) ⬝ᵥ (Aᵀ *ᵥ u - μ • θ) := dot_self_nonneg' _
  have e : (Aᵀ *ᵥ u - μ • θ) ⬝ᵥ (Aᵀ *ᵥ u - μ • θ)
      = (Aᵀ *ᵥ u) ⬝ᵥ (Aᵀ *ᵥ u) - 2 * μ * ((Aᵀ *ᵥ u) ⬝ᵥ θ) + μ ^ 2 * (θ ⬝ᵥ θ) := by
    simp only [sub_dotProduct, dotProduct_sub, smul_dotProduct, dotProduct_smul, smul_eq_mul,
      dotProduct_comm θ (Aᵀ *ᵥ u)]
    ring
  rw [hs] at e
  have hm : μ ^ 2 * (θ ⬝ᵥ θ) ≤ μ * ((A *ᵥ θ) ⬝ᵥ (A *ᵥ θ)) := by
    calc μ ^ 2 * (θ ⬝ᵥ θ) = μ * (μ * (θ ⬝ᵥ θ)) := by ring
      _ ≤ μ * ((A *ᵥ θ) ⬝ᵥ (A *ᵥ θ)) := mul_le_mul_of_nonneg_left (hμ θ) hμ0.le
  rw [h1, le_div_iff₀ hμ0]
  linarith

/-! ## The exact decomposition `y = α_𝒞 𝟙 + 𝕏_T β^𝒞_T + 𝗎` -/

/-- The coefficients `(α_𝒞, β^𝒞_T)` of the target on `Z_T = [𝟙, 𝕏_T]`, `T = S₀^𝒞`. -/
def c0C {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) : Option (S0C Q) → ℝ
  | none => alphaC Q
  | some j => betaC Q j.1

/-- In the sample, `y = α_𝒞 𝟙 + 𝕏_T β^𝒞_T + 𝗎` exactly (definition of `𝗎 = ε_𝒞(Z_i)`, and `supp β^𝒞 = T`). -/
theorem yraw_eq_Zmat_S0C_add_uVec {k : ℕ} {Ω : Type*} (Q : Measure ((Fin k → ℝ) × ℝ))
    (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (n : ℕ) (ω : Ω) :
    yraw (prefixData Z n ω) = Zmat (prefixData Z n ω) (S0C Q) *ᵥ c0C Q + uVec Q Z n ω := by
  funext i
  have hsum : ∑ j : S0C Q, xcol (prefixData Z n ω) j.1 i * c0C Q (some j)
      = ∑ j : Fin k, (Z i.val ω).1 j * betaC Q j := by
    have h1 : ∑ j : S0C Q, xcol (prefixData Z n ω) j.1 i * c0C Q (some j)
        = ∑ j ∈ S0C Q, (Z i.val ω).1 j * betaC Q j :=
      Finset.sum_coe_sort (S0C Q) (fun j => (Z i.val ω).1 j * betaC Q j)
    rw [h1]
    refine Finset.sum_subset (Finset.subset_univ _) fun j _ hj => ?_
    have hb : betaC Q j = 0 := by
      by_contra hne
      exact hj ((mem_S0C Q j).mpr hne)
    show (Z i.val ω).1 j * betaC Q j = 0
    rw [hb, mul_zero]
  rw [Pi.add_apply, Zmat_mulVec, hsum]
  simp only [uVec, epsC, c0C, yraw, prefixData]
  ring

/-! ## Step 1: eq. `A3:gain` -/

/-- **Eq. `A3:gain`.** On `Ω₀ ∩ Ω₁`, for every `S ⊇ T = S₀^𝒞`, eventually
`RSS_T - RSS_S ≤ (4 (V + 1)/λ_min(Γ)) log log n`. -/
theorem rssRaw_gain_le {k : ℕ} {Ω : Type*} [MeasurableSpace Ω]
    (Q : Measure ((Fin k → ℝ) × ℝ)) (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ)
    (hA8a : FixedCandA8a k Q P Z) (hA8b : FixedCandA8b Q) {ω : Ω}
    (hω : ω ∈ Omega0 Q P Z hA8a ∩ Omega1 Q P Z hA8a hA8b)
    (S : Finset (Fin k)) (hS : S0C Q ⊆ S) :
    ∀ᶠ n : ℕ in atTop,
      rssRaw (prefixData Z n ω) (S0C Q) - rssRaw (prefixData Z n ω) S
        ≤ (4 * (scoreV Q + 1) / lambdaMin (popGamma Q)) * Real.log (Real.log (n : ℝ)) := by
  have hQ := PopA8.of_A8a k Q P Z hA8a
  have hlam := lambdaMin_popGamma_pos Q hQ
  obtain ⟨N0, hN0⟩ := lemma_F2_a Q P Z hA8a hω.1
  obtain ⟨N1, -, hN1⟩ := lemma_L Q P Z hA8a hA8b hω.2
  filter_upwards [eventually_ge_atTop N0, eventually_ge_atTop N1] with n hn0 hn1
  obtain ⟨hreg, -, -, -, -, hG⟩ := hN0 n hn0
  have hn4 : 4 ≤ n := le_trans (le_max_left _ _) hreg.1
  have hn1' : 1 ≤ n := by omega
  have hnR : (0 : ℝ) < (n : ℝ) := by exact_mod_cast (by omega : 0 < n)
  have hμ0 : 0 < (n : ℝ) * lambdaMin (popGamma Q) / 2 := div_pos (mul_pos hnR hlam) two_pos
  -- `n⁻¹ 𝕫_Sᵀ 𝕫_S` is symmetric
  have htr : (sampleGamma (prefixData Z n ω) S)ᵀ = sampleGamma (prefixData Z n ω) S := by
    unfold sampleGamma
    rw [Matrix.transpose_smul, Matrix.transpose_mul, Matrix.transpose_transpose]
  have hherm : (sampleGamma (prefixData Z n ω) S).IsHermitian := isHermitian_of_transpose_eq htr
  -- `λ_min(𝕫_Sᵀ 𝕫_S) ≥ n λ_min(Γ)/2` in Rayleigh form (Lemma `A3:F2`(a))
  have hquad : ∀ w : Option S → ℝ, (n : ℝ) * lambdaMin (popGamma Q) / 2 * (w ⬝ᵥ w)
      ≤ (Zmat (prefixData Z n ω) S *ᵥ w) ⬝ᵥ (Zmat (prefixData Z n ω) S *ᵥ w) := by
    intro w
    have h1 := (le_lambdaMin_iff hherm (lambdaMin (popGamma Q) / 2)).mp (hG S) w
    have e : w ⬝ᵥ sampleGamma (prefixData Z n ω) S *ᵥ w
        = (1 / (n : ℝ)) * ((Zmat (prefixData Z n ω) S *ᵥ w) ⬝ᵥ (Zmat (prefixData Z n ω) S *ᵥ w)) := by
      rw [sampleGamma, Matrix.smul_mulVec, dotProduct_smul, quad_G, smul_eq_mul]
    rw [e] at h1
    calc (n : ℝ) * lambdaMin (popGamma Q) / 2 * (w ⬝ᵥ w)
        = (n : ℝ) * (lambdaMin (popGamma Q) / 2 * (w ⬝ᵥ w)) := by ring
      _ ≤ (n : ℝ) * ((1 / (n : ℝ)) *
            ((Zmat (prefixData Z n ω) S *ᵥ w) ⬝ᵥ (Zmat (prefixData Z n ω) S *ᵥ w))) :=
          mul_le_mul_of_nonneg_left h1 hnR.le
      _ = (Zmat (prefixData Z n ω) S *ᵥ w) ⬝ᵥ (Zmat (prefixData Z n ω) S *ᵥ w) := by
          rw [← mul_assoc, mul_one_div_cancel hnR.ne', one_mul]
  -- `RSS_T - RSS_S ≤ 𝗎ᵀ P_{Z_S} 𝗎 ≤ ‖𝕫_Sᵀ 𝗎‖² / (n λ_min(Γ)/2)`
  have hy := yraw_eq_Zmat_S0C_add_uVec Q Z n ω
  have h1 := rssRaw_sub_le_proj_Zmat hn1' (prefixData Z n ω) hS (fun j _ => hreg.2.2 j)
    (c0C Q) (uVec Q Z n ω) hy
  have h2 := colProj_quad_le_div (Zmat (prefixData Z n ω) S) hμ0 hquad (uVec Q Z n ω)
  -- Lemma `A3:L`
  have h3 := hN1 n hn1 S
  have h4 := div_le_div_of_nonneg_right h3 hμ0.le
  have e : 2 * (scoreV Q + 1) * (n : ℝ) * Real.log (Real.log (n : ℝ))
        / ((n : ℝ) * lambdaMin (popGamma Q) / 2)
      = 4 * (scoreV Q + 1) / lambdaMin (popGamma Q) * Real.log (Real.log (n : ℝ))
        * ((n : ℝ) / (n : ℝ)) := by
    ring
  rw [e, div_self hnR.ne',
    mul_one (4 * (scoreV Q + 1) / lambdaMin (popGamma Q) * Real.log (Real.log (n : ℝ)))] at h4
  exact h1.trans (h2.trans h4)

/-! ## Step 2: eq. `A3:odds` -/

/-- `C log x ≤ x/4 + C (log(4(C+1)) - 1)` for `C ≥ 0`, `x > 0` (from `log t ≤ t - 1` at `t = x/(4(C+1))`). -/
theorem mul_log_le_quarter {C x : ℝ} (hC : 0 ≤ C) (hx : 0 < x) :
    C * Real.log x ≤ x / 4 + C * (Real.log (4 * (C + 1)) - 1) := by
  have hM : (0 : ℝ) < 4 * (C + 1) := by linarith
  have h := Real.log_le_sub_one_of_pos (div_pos hx hM)
  rw [Real.log_div hx.ne' hM.ne'] at h
  have h1 : Real.log x ≤ x / (4 * (C + 1)) + (Real.log (4 * (C + 1)) - 1) := by
    have h' := add_le_add h (le_refl (Real.log (4 * (C + 1))))
    have e3 : Real.log x - Real.log (4 * (C + 1)) + Real.log (4 * (C + 1)) = Real.log x := by ring
    have e4 : x / (4 * (C + 1)) - 1 + Real.log (4 * (C + 1))
        = x / (4 * (C + 1)) + (Real.log (4 * (C + 1)) - 1) := by ring
    rw [e3, e4] at h'
    exact h'
  have h2 := mul_le_mul_of_nonneg_left h1 hC
  have h3 : C * x / (4 * (C + 1)) ≤ x / 4 := by
    rw [div_le_iff₀ hM]
    have e : x / 4 * (4 * (C + 1)) = C * x + x := by ring
    rw [e]
    linarith
  have e2 : C * (x / (4 * (C + 1)) + (Real.log (4 * (C + 1)) - 1))
      = C * x / (4 * (C + 1)) + C * (Real.log (4 * (C + 1)) - 1) := by ring
  rw [e2] at h2
  exact h2.trans (add_le_add h3 le_rfl)

/-- **Eq. `A3:odds`.** On `Ω₀ ∩ Ω₁`, for every `S ⊋ T = S₀^𝒞`: `Π(S ∣ Dₙ^𝒞) → 0`. -/
theorem tendsto_postModel_zero_of_ssuperset {k : ℕ} {Ω : Type*} [MeasurableSpace Ω]
    (Q : Measure ((Fin k → ℝ) × ℝ)) (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ)
    (hA8a : FixedCandA8a k Q P Z) (hA8b : FixedCandA8b Q) {ω : Ω}
    (hω : ω ∈ Omega0 Q P Z hA8a ∩ Omega1 Q P Z hA8a hA8b)
    (S : Finset (Fin k)) (hS : S0C Q ⊆ S) (hne : S ≠ S0C Q) :
    Tendsto (fun n : ℕ => postModel (prefixData Z n ω) S) atTop (𝓝 0) := by
  have hQ := PopA8.of_A8a k Q P Z hA8a
  have hk := hA8a.k_ge_two
  have hω0 : ω ∈ Omega0 Q P Z hA8a := hω.1
  obtain ⟨N0, hN0⟩ := lemma_F2_a Q P Z hA8a hω0
  have hτ := popVarY_pos Q hQ
  have hσC := sigma2C_pos Q hQ
  have hlam := lambdaMin_popGamma_pos Q hQ
  have hV := scoreV_nonneg Q
  have hb0 := b0_pos
  -- `d = |S \ T| ≥ 1`
  have hcard : (S0C Q).card + 1 ≤ S.card := by
    by_contra hc
    exact hne (Finset.eq_of_subset_of_card_le hS (by omega)).symm
  have hcardR : ((S0C Q).card : ℝ) + 1 ≤ (S.card : ℝ) := by exact_mod_cast hcard
  -- constants of the fixed law
  obtain ⟨G, hGdef⟩ : ∃ G : ℝ, G = 4 * (scoreV Q + 1) / lambdaMin (popGamma Q) := ⟨_, rfl⟩
  have hG0 : 0 ≤ G := by
    rw [hGdef]
    exact div_nonneg (by linarith) hlam.le
  obtain ⟨r, hrdef⟩ : ∃ r : ℝ, r = sigma2C Q / popVarY Q := ⟨_, rfl⟩
  have hr : 0 < r := by
    rw [hrdef]
    exact div_pos hσC hτ
  obtain ⟨C1, hC1def⟩ : ∃ C1 : ℝ, C1 = 8 * G / popVarY Q / r := ⟨_, rfl⟩
  have hC10 : 0 ≤ C1 := by
    rw [hC1def]
    exact div_nonneg (div_nonneg (by linarith) hτ.le) hr.le
  obtain ⟨C2, hC2def⟩ : ∃ C2 : ℝ, C2 = 8 / r := ⟨_, rfl⟩
  obtain ⟨K, hKdef⟩ : ∃ K : ℝ, K = Real.log (Nat.choose (2 * k - 1) k : ℝ)
      + (S.card : ℝ) / 2 * Real.log 2 + C2 + C1 * (Real.log (4 * (C1 + 1)) - 1) := ⟨_, rfl⟩
  -- `Q_S/(n-1) → 1 - ρ_S² = 1 - ρ_𝒞² = σ_𝒞²/τ_y² = r > 0` (Lemma `A3:F2`(b), Lemma `A3:M0`(c))
  have hrho : 1 - rho2S Q S = r := by
    rw [hrdef, (lemma_M0_c Q hQ S hS).2.2.2]
    ring
  have hlimS := (lemma_F2_b Q P Z hA8a hω0 S).2.2
  rw [hrho] at hlimS
  have Eqs : ∀ᶠ n : ℕ in atTop, r / 2 < QS (prefixData Z n ω) S / ((n : ℝ) - 1) :=
    hlimS.eventually (lt_mem_nhds (by linarith))
  have Eg := rssRaw_gain_le Q P Z hA8a hA8b hω S hS
  -- the envelope `exp(K - (1/4) log(n+1)) → 0`
  have hexp : Tendsto (fun n : ℕ => Real.exp (K - 1 / 4 * Real.log ((n : ℝ) + 1))) atTop (𝓝 0) := by
    have h0 : Tendsto (fun n : ℕ => (n : ℝ) + 1) atTop atTop :=
      tendsto_atTop_add_const_right _ 1 tendsto_natCast_atTop_atTop
    have h1 : Tendsto (fun n : ℕ => 1 / 4 * Real.log ((n : ℝ) + 1)) atTop atTop :=
      (Real.tendsto_log_atTop.comp h0).const_mul_atTop (by norm_num)
    have h2 : Tendsto (fun n : ℕ => -(1 / 4 * Real.log ((n : ℝ) + 1))) atTop atBot :=
      tendsto_neg_atTop_atBot.comp h1
    have h3 : Tendsto (fun n : ℕ => K + -(1 / 4 * Real.log ((n : ℝ) + 1))) atTop atBot :=
      tendsto_atBot_add_const_left atTop K h2
    have h4 : Tendsto (fun n : ℕ => K - 1 / 4 * Real.log ((n : ℝ) + 1)) atTop atBot :=
      h3.congr fun n => (sub_eq_add_neg _ _).symm
    exact Real.tendsto_exp_atBot.comp h4
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hexp ?_ ?_
  · filter_upwards [eventually_ge_atTop N0] with n hn
    obtain ⟨hreg, -⟩ := hN0 n hn
    have hn1 : 1 ≤ n := by
      have := le_trans (le_max_left 4 (2 * k)) hreg.1
      omega
    exact (postProb_mem_Icc hn1 (prefixData Z n ω) _).1
  · filter_upwards [eventually_ge_atTop N0, eventually_ge_atTop 16, Eqs, Eg] with n hn h16 hq hgain
    rw [← hGdef] at hgain
    obtain ⟨hreg, -, ⟨hsy2, -⟩, -, hl, -⟩ := hN0 n hn
    have hn4 : 4 ≤ n := le_trans (le_max_left _ _) hreg.1
    have hn1 : 1 ≤ n := by omega
    have hnR : (16 : ℝ) ≤ (n : ℝ) := by exact_mod_cast h16
    have hn1R : (0 : ℝ) < (n : ℝ) - 1 := by linarith
    have hn0R : (0 : ℝ) < (n : ℝ) := by linarith
    have hnp1 : (0 : ℝ) < (n : ℝ) + 1 := by linarith
    -- `π(S) ≤ w_S / w_T`
    have hSp := scoreW_pos hn1 (prefixData Z n ω) S
    have hTp := scoreW_pos hn1 (prefixData Z n ω) (S0C Q)
    have h1 : postModel (prefixData Z n ω) S
        ≤ scoreW (prefixData Z n ω) S / scoreW (prefixData Z n ω) (S0C Q) := by
      rw [(lemma_F1_o hreg hk).1 S]
      have hsum : scoreW (prefixData Z n ω) (S0C Q)
          ≤ ∑ S' : Finset (Fin k), scoreW (prefixData Z n ω) S' :=
        Finset.single_le_sum (f := fun S' => scoreW (prefixData Z n ω) S')
          (fun S' _ => (scoreW_pos hn1 (prefixData Z n ω) S').le) (Finset.mem_univ _)
      exact div_le_div_of_nonneg_left hSp.le hTp hsum
    refine h1.trans ((Real.log_le_iff_le_exp (div_pos hSp hTp)).mp ?_)
    rw [Real.log_div hSp.ne' hTp.ne', log_scoreW hn1 (prefixData Z n ω) S,
      log_scoreW hn1 (prefixData Z n ω) (S0C Q)]
    -- the prior term: `log(w(|S|)/w(|T|)) ≤ log c_k`
    have hwS := wPrior_card_pos k S
    have hwT := wPrior_card_pos k (S0C Q)
    have hA : Real.log (wPrior k S.card) - Real.log (wPrior k (S0C Q).card)
        ≤ Real.log (Nat.choose (2 * k - 1) k : ℝ) := by
      rw [← Real.log_div hwS.ne' hwT.ne']
      exact Real.log_le_log (div_pos hwS hwT) ((lemma_F1_o hreg hk).2 S (S0C Q))
    -- the determinant term (Lemma `A3:F1`(ii))
    have hiiS := (lemma_F1_ii hreg hk hl S).1
    have hiiT := (lemma_F1_ii hreg hk hl (S0C Q)).2
    have hlog2 : Real.log (((n : ℝ) + 1) / 2) = Real.log ((n : ℝ) + 1) - Real.log 2 :=
      Real.log_div hnp1.ne' (by norm_num)
    rw [hlog2] at hiiS
    have eS : (S.card : ℝ) * (Real.log ((n : ℝ) + 1) - Real.log 2)
        = (S.card : ℝ) * Real.log ((n : ℝ) + 1) - (S.card : ℝ) * Real.log 2 := by ring
    rw [eS] at hiiS
    have hlogn1 : 0 ≤ Real.log ((n : ℝ) + 1) := Real.log_nonneg (by linarith)
    have hB := mul_le_mul_of_nonneg_right hcardR hlogn1
    have eB : (((S0C Q).card : ℝ) + 1) * Real.log ((n : ℝ) + 1)
        = ((S0C Q).card : ℝ) * Real.log ((n : ℝ) + 1) + Real.log ((n : ℝ) + 1) := by ring
    rw [eB] at hB
    -- `log log n ≥ 0`
    have hexp1 : Real.exp 1 ≤ (n : ℝ) := by
      have := Real.exp_one_lt_d9
      linarith
    have hlogn : 1 ≤ Real.log (n : ℝ) := by
      have h := Real.log_le_log (Real.exp_pos 1) hexp1
      rwa [Real.log_exp] at h
    have hLL : 0 ≤ Real.log (Real.log (n : ℝ)) := Real.log_nonneg hlogn
    have hGL : 0 ≤ G * Real.log (Real.log (n : ℝ)) := mul_nonneg hG0 hLL
    -- the fit term: `Q_T - Q_S ≤ RSS^std_T + 2 - RSS^std_S ≤ g_n` (Lemma `A3:F1`(iii), eq. `A3:rss`)
    have hXS : 0 < 2 * b0 + QS (prefixData Z n ω) S := by
      have := QS_nonneg hn1 (prefixData Z n ω) S
      linarith
    have hXT : 0 < 2 * b0 + QS (prefixData Z n ω) (S0C Q) := by
      have := QS_nonneg hn1 (prefixData Z n ω) (S0C Q)
      linarith
    have hF1S := (lemma_F1_iii hreg hk hl S).1
    have hF1T := (lemma_F1_iii hreg hk hl (S0C Q)).2
    have hrS := rssRaw_eq_sy_sq_mul_rssStd (prefixData Z n ω) S hreg.2.1
    have hrT := rssRaw_eq_sy_sq_mul_rssStd (prefixData Z n ω) (S0C Q) hreg.2.1
    obtain ⟨d, hddef⟩ : ∃ d : ℝ, d = 2 * G * Real.log (Real.log (n : ℝ)) / popVarY Q := ⟨_, rfl⟩
    have hd0 : 0 ≤ d := by
      rw [hddef]
      exact div_nonneg (by linarith) hτ.le
    have hstd : rssStd (prefixData Z n ω) (S0C Q) - rssStd (prefixData Z n ω) S ≤ d := by
      rw [hddef, le_div_iff₀ hτ]
      rcases le_or_gt 0 (rssStd (prefixData Z n ω) (S0C Q) - rssStd (prefixData Z n ω) S)
        with hΔ | hΔ
      · have hm := mul_le_mul_of_nonneg_right hsy2 hΔ
        have e : sy (prefixData Z n ω) ^ 2
              * (rssStd (prefixData Z n ω) (S0C Q) - rssStd (prefixData Z n ω) S)
            = rssRaw (prefixData Z n ω) (S0C Q) - rssRaw (prefixData Z n ω) S := by
          rw [hrT, hrS]
          ring
        rw [e] at hm
        linarith
      · have := mul_neg_of_neg_of_pos hΔ hτ
        linarith
    obtain ⟨g, hgdef⟩ : ∃ g : ℝ, g = d + 2 := ⟨_, rfl⟩
    have hg0 : 0 ≤ g := by
      rw [hgdef]
      linarith
    have hQdiff : QS (prefixData Z n ω) (S0C Q) - QS (prefixData Z n ω) S ≤ g := by
      rw [hgdef]
      linarith
    -- the denominator: `2b₀ + Q_S ≥ (r/2)(n - 1)` (Lemma `A3:F2`(b))
    have hq' : r / 2 * ((n : ℝ) - 1) < QS (prefixData Z n ω) S := (lt_div_iff₀ hn1R).mp hq
    have hlow : 0 < r / 2 * ((n : ℝ) - 1) := mul_pos (by linarith) hn1R
    have hXSge : r / 2 * ((n : ℝ) - 1) ≤ 2 * b0 + QS (prefixData Z n ω) S := by linarith
    -- `log t ≤ t - 1`
    have hlogX : Real.log (2 * b0 + QS (prefixData Z n ω) (S0C Q))
          - Real.log (2 * b0 + QS (prefixData Z n ω) S)
        ≤ (QS (prefixData Z n ω) (S0C Q) - QS (prefixData Z n ω) S)
          / (2 * b0 + QS (prefixData Z n ω) S) := by
      rw [← Real.log_div hXT.ne' hXS.ne']
      have h := Real.log_le_sub_one_of_pos (div_pos hXT hXS)
      rw [div_sub_one hXS.ne',
        show (2 * b0 + QS (prefixData Z n ω) (S0C Q)) - (2 * b0 + QS (prefixData Z n ω) S)
          = QS (prefixData Z n ω) (S0C Q) - QS (prefixData Z n ω) S by ring] at h
      exact h
    have hfrac : (QS (prefixData Z n ω) (S0C Q) - QS (prefixData Z n ω) S)
          / (2 * b0 + QS (prefixData Z n ω) S)
        ≤ g / (r / 2 * ((n : ℝ) - 1)) :=
      (div_le_div_of_nonneg_right hQdiff hXS.le).trans (div_le_div_of_nonneg_left hg0 hlow hXSge)
    -- `ν ≤ n` and `n/(n-1) ≤ 2`, i.e. `ν ≤ 2(n - 1)`
    have hν0 : 0 ≤ nuPost n := (nuPost_pos n).le
    have hν2 : nuPost n ≤ 2 * ((n : ℝ) - 1) := by
      have ha0 : a0 ≤ 1 / 2 := by unfold a0; norm_num
      unfold nuPost
      linarith
    have hC : nuPost n * (Real.log (2 * b0 + QS (prefixData Z n ω) (S0C Q))
          - Real.log (2 * b0 + QS (prefixData Z n ω) S)) ≤ 4 * g / r := by
      have s1 := mul_le_mul_of_nonneg_left (hlogX.trans hfrac) hν0
      have s2 : nuPost n * (g / (r / 2 * ((n : ℝ) - 1))) ≤ 4 * g / r := by
        rw [mul_div_assoc', div_le_div_iff₀ hlow hr]
        have t1 := mul_le_mul_of_nonneg_right hν2 (mul_nonneg hg0 hr.le)
        linarith
      exact s1.trans s2
    -- `4 g_n / r = C_{1,P} log log n + C_{2,P}`-type split
    have h4g : 4 * g / r = C1 * Real.log (Real.log (n : ℝ)) + C2 := by
      rw [hgdef, hddef, hC1def, hC2def]
      ring
    rw [h4g] at hC
    have eC : nuPost n * (Real.log (2 * b0 + QS (prefixData Z n ω) (S0C Q))
          - Real.log (2 * b0 + QS (prefixData Z n ω) S))
        = nuPost n * Real.log (2 * b0 + QS (prefixData Z n ω) (S0C Q))
          - nuPost n * Real.log (2 * b0 + QS (prefixData Z n ω) S) := by ring
    rw [eC] at hC
    -- `C_{1,P} log log n ≤ (1/4) log(n+1) + const`
    have hLog := mul_log_le_quarter hC10 (by linarith : (0 : ℝ) < Real.log (n : ℝ))
    have hlogle : Real.log (n : ℝ) ≤ Real.log ((n : ℝ) + 1) := Real.log_le_log hn0R (by linarith)
    rw [hKdef]
    linarith

/-! ## The event `Ω⋆` -/

/-- **The event `Ω⋆ = Ω₀ ∩ Ω₁`** of part (iii): one event for all three conclusions and all `ε`. -/
def OmegaStar {k : ℕ} {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ)) (P : Measure Ω)
    (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (hA8a : FixedCandA8a k Q P Z) (hA8b : FixedCandA8b Q) : Set Ω :=
  Omega0 Q P Z hA8a ∩ Omega1 Q P Z hA8a hA8b

theorem measurableSet_OmegaStar {k : ℕ} {Ω : Type*} [MeasurableSpace Ω]
    (Q : Measure ((Fin k → ℝ) × ℝ)) (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ)
    (hA8a : FixedCandA8a k Q P Z) (hA8b : FixedCandA8b Q) :
    MeasurableSet (OmegaStar Q P Z hA8a hA8b) :=
  (measurableSet_Omega0 Q P Z hA8a).inter (measurableSet_Omega1 Q P Z hA8a hA8b)

theorem measure_OmegaStar {k : ℕ} {Ω : Type*} [MeasurableSpace Ω]
    (Q : Measure ((Fin k → ℝ) × ℝ)) (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ)
    (hA8a : FixedCandA8a k Q P Z) (hA8b : FixedCandA8b Q) :
    P (OmegaStar Q P Z hA8a hA8b) = 1 := by
  have := hA8a.P_prob
  rw [← prob_compl_eq_zero_iff (measurableSet_OmegaStar Q P Z hA8a hA8b)]
  have h0 : P (Omega0 Q P Z hA8a)ᶜ = 0 :=
    (prob_compl_eq_zero_iff (measurableSet_Omega0 Q P Z hA8a)).mpr (measure_Omega0 Q P Z hA8a)
  have h1 : P (Omega1 Q P Z hA8a hA8b)ᶜ = 0 :=
    (prob_compl_eq_zero_iff (measurableSet_Omega1 Q P Z hA8a hA8b)).mpr
      (measure_Omega1 Q P Z hA8a hA8b)
  show P (Omega0 Q P Z hA8a ∩ Omega1 Q P Z hA8a hA8b)ᶜ = 0
  rw [Set.compl_inter]
  exact measure_union_null h0 h1

/-! ## Step 3: Theorem `thm:mis`(iii) -/

/-- **Theorem `thm:mis`(iii) (selection).** On `Ω⋆ = Ω₀ ∩ Ω₁`: `Π(S₀^𝒞 ∣ Dₙ^𝒞) → 1`, and for all large `n`,
`MPM = S₀^𝒞` and `S₀^𝒞` is the unique highest-probability model (so `HPM = S₀^𝒞` under every tie rule). -/
theorem thm_mis_partIII {k : ℕ} {Ω : Type*} [MeasurableSpace Ω]
    (Q : Measure ((Fin k → ℝ) × ℝ)) (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ)
    (hA8a : FixedCandA8a k Q P Z) (hA8b : FixedCandA8b Q) {ω : Ω}
    (hω : ω ∈ OmegaStar Q P Z hA8a hA8b) :
    Tendsto (fun n : ℕ => postModel (prefixData Z n ω) (S0C Q)) atTop (𝓝 1) ∧
    (∀ᶠ n : ℕ in atTop,
      mpm (prefixData Z n ω) = S0C Q ∧
      ∀ S : Finset (Fin k), IsHPM (prefixData Z n ω) S ↔ S = S0C Q) := by
  have hk := hA8a.k_ge_two
  have hω' : ω ∈ Omega0 Q P Z hA8a ∩ Omega1 Q P Z hA8a hA8b := hω
  have hω0 : ω ∈ Omega0 Q P Z hA8a := hω'.1
  obtain ⟨N0, hN0⟩ := lemma_F2_a Q P Z hA8a hω0
  -- every `S ≠ T` has `Π(S ∣ Dₙ^𝒞) → 0` (Section `A3:sec-ii` and eq. `A3:odds`)
  have hzero : ∀ S ∈ (Finset.univ : Finset (Finset (Fin k))).erase (S0C Q),
      Tendsto (fun n : ℕ => postModel (prefixData Z n ω) S) atTop (𝓝 0) := by
    intro S hS
    have hne : S ≠ S0C Q := (Finset.mem_erase.mp hS).1
    by_cases hsub : S0C Q ⊆ S
    · exact tendsto_postModel_zero_of_ssuperset Q P Z hA8a hA8b hω' S hsub hne
    · exact tendsto_postModel_zero_of_not_superset Q P Z hA8a hω0 S hsub
  have hsum : Tendsto (fun n : ℕ => ∑ S ∈ (Finset.univ : Finset (Finset (Fin k))).erase (S0C Q),
      postModel (prefixData Z n ω) S) atTop (𝓝 0) := by
    have h := tendsto_finsetSum ((Finset.univ : Finset (Finset (Fin k))).erase (S0C Q)) hzero
    rw [Finset.sum_const_zero] at h
    exact h
  have h1 := (tendsto_const_nhds (x := (1 : ℝ))).sub hsum
  rw [sub_zero] at h1
  -- `1 - π(T) = ∑_{S ≠ T} π(S) → 0`
  have hT : Tendsto (fun n : ℕ => postModel (prefixData Z n ω) (S0C Q)) atTop (𝓝 1) := by
    refine h1.congr' ?_
    filter_upwards [eventually_ge_atTop N0] with n hn
    obtain ⟨hreg, -⟩ := hN0 n hn
    have hn1 : 1 ≤ n := by
      have := le_trans (le_max_left 4 (2 * k)) hreg.1
      omega
    have hpos : 0 < ∑ S' : Finset (Fin k), scoreW (prefixData Z n ω) S' :=
      Finset.sum_pos (fun S' _ => scoreW_pos hn1 (prefixData Z n ω) S') Finset.univ_nonempty
    have e2 : ∑ S : Finset (Fin k), postModel (prefixData Z n ω) S = 1 := by
      simp_rw [(lemma_F1_o hreg hk).1]
      rw [← Finset.sum_div]
      exact div_self hpos.ne'
    have e3 := Finset.add_sum_erase (Finset.univ : Finset (Finset (Fin k)))
      (fun S => postModel (prefixData Z n ω) S) (Finset.mem_univ (S0C Q))
    show 1 - _ = _
    linarith
  refine ⟨hT, ?_⟩
  -- `π(T) > 1/2` eventually; then (I-4) item 2
  have hhalf : ∀ᶠ n : ℕ in atTop, 1 / 2 < postModel (prefixData Z n ω) (S0C Q) :=
    hT.eventually (lt_mem_nhds (by norm_num))
  filter_upwards [hhalf, eventually_ge_atTop N0,
    eventually_not_exceptional_of_mem_Omega0 Q P Z hA8a hω0] with n hh hn hD
  obtain ⟨hreg, -⟩ := hN0 n hn
  have hn1 : 1 ≤ n := by
    have := le_trans (le_max_left 4 (2 * k)) hreg.1
    omega
  obtain ⟨huniq, hmpm⟩ := TS.hpm_mpm_of_half hn1 (prefixData Z n ω) hD (S0C Q) hh
  refine ⟨hmpm, fun S => ⟨huniq S, ?_⟩⟩
  intro hS
  subst hS
  show ∀ T' : Finset (Fin k), postModel (prefixData Z n ω) T' ≤ postModel (prefixData Z n ω) (S0C Q)
  intro T'
  by_cases hT' : T' = S0C Q
  · exact le_of_eq (congrArg (postModel (prefixData Z n ω)) hT')
  · have h2 : postModel (prefixData Z n ω) T' + postModel (prefixData Z n ω) (S0C Q) ≤ 1 :=
      TS.postProb_model_add_le hn1 (prefixData Z n ω) (fun S' => S' = T') (fun S' => S' = S0C Q)
        (fun U hU1 hU2 => hT' (hU1.symm.trans hU2))
    linarith

end SmcBvs.ThmM
