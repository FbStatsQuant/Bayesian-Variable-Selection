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
* `tendsto_postModel_zero_of_ssuperset` — **eq. `A3:odds`**: on `Ω₀ ∩ Ω₁`, `Π(S ∣ Dₙ^𝒞) → 0` for every `S ⊋ T`.
* `OmegaStar`, `measurableSet_OmegaStar`, `measure_OmegaStar` — the one event `Ω⋆ = Ω₀ ∩ Ω₁`, `P Ω⋆ = 1`.
* `thm_mis_partIII` — **Theorem `thm:mis`(iii)** (Step 3): on `Ω⋆`, `Π(T ∣ Dₙ^𝒞) → 1`, and for all large `n`,
  `MPM = T` and `T` is the unique highest-probability model.

Route: the paper's, step by step. Step 1 uses `rssRaw_sub_le_proj_Zmat` (`RSS_T - RSS_S ≤ 𝗎ᵀ P_{Z_S} 𝗎`), then
`colProj_quad_le_div` with `μ = n λ_min(Γ)/2` (Lemma `A3:F2`(a)) and Lemma `A3:L`. Step 2 applies `log_postModel_le` with reference model `T`.
The determinant ratio contributes a penalty of order `log(n+1)`, while the fit gain is of order `log log n`. Step 3 sums the finitely many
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

/-- **Eq. `A3:odds`.** On `Ω₀ ∩ Ω₁`, for every `S ⊋ T = S₀^𝒞`: `Π(S ∣ Dₙ^𝒞) → 0`. -/
theorem tendsto_postModel_zero_of_ssuperset {k : ℕ} {Ω : Type*} [MeasurableSpace Ω]
    (Q : Measure ((Fin k → ℝ) × ℝ)) (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ)
    (hA8a : FixedCandA8a k Q P Z) (hA8b : FixedCandA8b Q) {ω : Ω}
    (hω : ω ∈ Omega0 Q P Z hA8a ∩ Omega1 Q P Z hA8a hA8b)
    (S : Finset (Fin k)) (hS : S0C Q ⊆ S) (hne : S ≠ S0C Q) :
    Tendsto (fun n : ℕ => postModel (prefixData Z n ω) S) atTop (𝓝 0) := by
  have hQ := PopA8.of_A8a k Q P Z hA8a
  have hk := hA8a.k_ge_two
  obtain ⟨N0, hN0⟩ := lemma_F2_a Q P Z hA8a hω.1
  let T := S0C Q
  let d : ℕ := S.card - T.card
  have hcard : T.card < S.card := by
    by_contra! hc
    exact hne (Finset.eq_of_subset_of_card_le hS hc).symm
  have hd : 0 < (d : ℝ) := Nat.cast_pos.mpr (Nat.sub_pos_of_lt hcard)
  have hSnonempty := Finset.card_pos.mp (lt_of_le_of_lt (Nat.zero_le _) hcard)
  let D (n : ℕ) := prefixData Z n ω
  let q (n : ℕ) (U : Finset (Fin k)) := 2 * b0 + QS (D n) U
  let G := 4 * (scoreV Q + 1) / lambdaMin (popGamma Q)
  let g (n : ℕ) := (2 * G / popVarY Q) * Real.log (Real.log (n : ℝ)) + 2
  let r := sigma2C Q / popVarY Q
  have hτ := popVarY_pos Q hQ
  have hr : 0 < r := div_pos (sigma2C_pos Q hQ) hτ
  have hG : 0 ≤ G := div_nonneg (by linarith [scoreV_nonneg Q]) (lambdaMin_popGamma_pos Q hQ).le
  -- Both q_S and ν have limits after scaling by n - 1.
  have hq : Tendsto (fun n : ℕ => q n S / ((n : ℝ) - 1)) atTop (𝓝 r) := by
    have h := (tendsto_sub_one_atTop.const_div_atTop (2 * b0)).add
      (lemma_F2_b Q P Z hA8a hω.1 S).2.2
    rw [zero_add, one_sub_rho2S, (lemma_M0_c Q hQ S hS).2.2.1] at h
    exact h.congr fun n => (add_div _ _ _).symm
  have hν : Tendsto (fun n : ℕ => nuPost n / ((n : ℝ) - 1)) atTop (𝓝 (1 / 2 : ℝ)) := by
    have h := (tendsto_sub_one_atTop.const_div_atTop a0).add (tendsto_nat_div_sub_one.div_const 2)
    rw [zero_add] at h
    exact h.congr fun n => by dsimp only [nuPost]; ring
  have hνq : Tendsto (fun n : ℕ => nuPost n / q n S) atTop (𝓝 (1 / (2 * r))) := by
    have h := hν.div hq hr.ne'
    rw [show (1 / 2 : ℝ) / r = 1 / (2 * r) by rw [div_div]] at h
    refine h.congr' ?_
    filter_upwards [tendsto_sub_one_atTop.eventually_gt_atTop 0] with n hn
    exact div_div_div_cancel_right₀ (ne_of_gt hn) _ _
  let L (n : ℕ) := Real.log ((n : ℝ) + 1)
  have hNat : Tendsto (fun n : ℕ => (n : ℝ)) atTop atTop := tendsto_natCast_atTop_atTop
  have hL : Tendsto L atTop atTop :=
    Real.tendsto_log_atTop.comp (tendsto_atTop_add_const_right _ 1 hNat)
  have hlogN := Real.tendsto_log_atTop.comp hNat
  have hLL : Tendsto (fun n : ℕ => Real.log (Real.log (n : ℝ)) / L n) atTop (𝓝 0) := by
    have hu : Tendsto (fun n : ℕ => Real.log (L n) / L n) atTop (𝓝 0) :=
      Real.isLittleO_log_id_atTop.tendsto_div_nhds_zero.comp hL
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hu ?_ ?_
    · filter_upwards [hlogN.eventually_ge_atTop 1, hL.eventually_gt_atTop 0] with n hn hLn
      exact div_nonneg (Real.log_nonneg hn) hLn.le
    · filter_upwards [hNat.eventually_gt_atTop 0, hlogN.eventually_gt_atTop 0,
        hL.eventually_gt_atTop 0] with n hn hlog hLn
      exact div_le_div_of_nonneg_right
        (Real.log_le_log hlog (Real.log_le_log hn (by linarith : (n : ℝ) ≤ n + 1))) hLn.le
  have hg : Tendsto (fun n : ℕ => g n / L n) atTop (𝓝 0) := by
    have h := (hLL.const_mul (2 * G / popVarY Q)).add (hL.const_div_atTop 2)
    rw [mul_zero, zero_add] at h
    exact h.congr fun n => by dsimp only [g]; ring
  have hpen : Tendsto (fun n : ℕ => Real.log (((n : ℝ) + 1) / 2) / L n) atTop (𝓝 1) := by
    have h := (tendsto_const_nhds (x := (1 : ℝ))).sub (hL.const_div_atTop (Real.log 2))
    rw [sub_zero] at h
    refine h.congr' ?_
    filter_upwards [hL.eventually_gt_atTop 0] with n hn
    rw [Real.log_div (by positivity : (n : ℝ) + 1 ≠ 0) (by norm_num : (2 : ℝ) ≠ 0)]
    change 1 - Real.log 2 / L n = (L n - Real.log 2) / L n
    rw [sub_div, div_self (ne_of_gt hn)]
  let K := Real.log (Nat.choose (2 * k - 1) k : ℝ)
  let E (n : ℕ) := K - (d : ℝ) / 2 * Real.log (((n : ℝ) + 1) / 2) + nuPost n / q n S * g n
  have hnorm : Tendsto (fun n : ℕ => E n / L n) atTop (𝓝 (0 - (d : ℝ) / 2)) := by
    have h := ((hL.const_div_atTop K).sub (hpen.const_mul ((d : ℝ) / 2))).add (hνq.mul hg)
    rw [mul_one, mul_zero, add_zero] at h
    exact h.congr fun n => by dsimp only [E]; ring
  have hE : Tendsto E atTop atBot := by
    refine (hL.atTop_mul_neg (by linarith : 0 - (d : ℝ) / 2 < 0) hnorm).congr' ?_
    filter_upwards [hL.eventually_gt_atTop 0] with n hn
    exact mul_div_cancel₀ _ (ne_of_gt hn)
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds
    (Real.tendsto_exp_atBot.comp hE) ?_ ?_
  · filter_upwards [eventually_ge_atTop 1] with n hn
    exact (postProb_mem_Icc hn (D n) _).1
  · filter_upwards [eventually_ge_atTop N0, hlogN.eventually_ge_atTop 1,
      rssRaw_gain_le Q P Z hA8a hA8b hω S hS] with n hn hlog hgain
    obtain ⟨hreg, -, ⟨hsy, -⟩, -, hl, -⟩ := hN0 n hn
    have hn1 : 1 ≤ n := by
      have := hreg.1
      omega
    refine (log_postModel_le hreg hk S T).trans (Real.exp_le_exp.mpr ?_)
    have hdet := Real.log_le_log (pow_pos (by positivity : 0 < ((n : ℝ) + 1) / 2) d)
      (DS_ratio_ge_of_subset hreg hk hl hS hSnonempty)
    rw [Real.log_pow] at hdet
    -- Translate the raw RSS gain to a bound on q_T - q_S, using s_y² ≥ τ_y²/2.
    have hGL := mul_nonneg hG (Real.log_nonneg hlog)
    have hraw : sy (D n) ^ 2 * (rssStd (D n) T - rssStd (D n) S)
        ≤ G * Real.log (Real.log (n : ℝ)) := by
      rw [mul_sub, ← rssRaw_eq_sy_sq_mul_rssStd (D n) T hreg.2.1,
        ← rssRaw_eq_sy_sq_mul_rssStd (D n) S hreg.2.1]
      exact hgain
    have hstd : rssStd (D n) T - rssStd (D n) S
        ≤ 2 * G / popVarY Q * Real.log (Real.log (n : ℝ)) := calc
      _ ≤ G * Real.log (Real.log (n : ℝ)) / sy (D n) ^ 2 := by
        rw [le_div_iff₀ (sq_pos_of_pos hreg.2.1), mul_comm _ (sy (D n) ^ 2)]
        exact hraw
      _ ≤ G * Real.log (Real.log (n : ℝ)) / (popVarY Q / 2) :=
        div_le_div_of_nonneg_left hGL (half_pos hτ) hsy
      _ = _ := by rw [div_div_eq_mul_div]; ring
    have hdiff : q n T - q n S ≤ g n := by
      dsimp only [q, g]
      linarith only [hstd, (lemma_F1_iii hreg hk hl T).2, (lemma_F1_iii hreg hk hl S).1]
    have hpos (U : Finset (Fin k)) : 0 < q n U := by
      dsimp only [q]
      linarith [b0_pos, QS_nonneg hn1 (D n) U]
    have hfit : -(nuPost n * Real.log (q n S / q n T)) ≤ nuPost n / q n S * g n := calc
      _ = nuPost n * Real.log (q n T / q n S) := by
        rw [Real.log_div (hpos S).ne' (hpos T).ne', Real.log_div (hpos T).ne' (hpos S).ne']
        ring
      _ ≤ nuPost n * ((q n T - q n S) / q n S) := by
        rw [← div_sub_one (hpos S).ne']
        exact mul_le_mul_of_nonneg_left (Real.log_le_sub_one_of_pos (div_pos (hpos T) (hpos S)))
          (nuPost_pos n).le
      _ ≤ nuPost n * (g n / q n S) := mul_le_mul_of_nonneg_left
        (div_le_div_of_nonneg_right hdiff (hpos S).le) (nuPost_pos n).le
      _ = _ := by ring
    change K - 1 / 2 * Real.log (DS (D n) S / DS (D n) T) - nuPost n * Real.log (q n S / q n T)
      ≤ E n
    dsimp only [E]
    linarith only [hdet, hfit]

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
