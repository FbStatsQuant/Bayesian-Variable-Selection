import SmcBvs.ThmM.Statement
import SmcBvs.ThmM.PopM0
import SmcBvs.ThmM.ScoreF1
import SmcBvs.ThmM.LimitsF2
import SmcBvs.ThmS.Summaries

/-!
# Theorem 3 (`thm:mis`), part (ii): inclusion `Π(S ⊇ S₀^𝒞 ∣ Dₙ^𝒞) → 1` on `Ω₀`

Manuscript: `appendix/A3_thm3.tex` §`A3:sec-ii` (l.297–320).

## Contents
* `eventually_not_exceptional_of_mem_Omega0` — on `Ω₀`, eventually no data set is exceptional
  (Lemma `A3:F2`(a) + `isRegular_not_exceptional`).
* `scoreW_pos`, `log_scoreW` — the unnormalised model score is positive and its logarithm splits as in eq. `A3:post`.
* `postModel_le_exp` — the deterministic bound of l.300–314: for a regular data set with `λ_min(G_𝒞) ≥ 1` and
  `(2b₀ + Q_S)/(2b₀ + Q_𝒞) > m > 1`,
  `Π(S ∣ Dₙ) ≤ exp(log c_k + (k/2) log(n+1) - (n/2) log m)`.
* `half_mul_log_succ_le` — `(k/2) log(n+1) ≤ (c/4)(n+1) + (k/2)(-1 - log(c/(2k)))` (so the bound is `exp(K - (c/4) n)`).
* `tendsto_postModel_zero_of_not_superset` — for every `S ⊉ S₀^𝒞`, `Π(S ∣ Dₙ^𝒞) → 0` on `Ω₀` (eq. `A3:ex`).
* `postProb_model_eq_sum`, `postProb_univ_eq_one` — `Π(B ∣ D) = ∑_{S ∈ B} Π(S ∣ D)` when `Ω = 2^{[k]}`.
* `thm_mis_partII` — **Theorem `thm:mis`(ii)**: on `Ω₀`, `Π(S ⊇ S₀^𝒞 ∣ Dₙ^𝒞) → 1`.

All hypotheses are explicit binders; no `variable` blocks, no `Fact`/`IsProbabilityMeasure` instances (the only
instance arguments are `DecidablePred` for a finite `filter`).  Only the standard axioms.
-/

noncomputable section
open scoped BigOperators ENNReal Topology
open MeasureTheory Filter

namespace SmcBvs.ThmM

/-! ## Eventually not exceptional -/

/-- On `Ω₀`, from some index on every data set `Dₙ^𝒞` is regular, hence not exceptional. -/
theorem eventually_not_exceptional_of_mem_Omega0 {k : ℕ} {Ω : Type*} [MeasurableSpace Ω]
    (Q : Measure ((Fin k → ℝ) × ℝ)) (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ)
    (hA8a : FixedCandA8a k Q P Z) {ω : Ω} (hω : ω ∈ Omega0 Q P Z hA8a) :
    ∀ᶠ n : ℕ in atTop, ¬ Exceptional (prefixData Z n ω) := by
  obtain ⟨N0, hN0⟩ := lemma_F2_a Q P Z hA8a hω
  filter_upwards [eventually_ge_atTop N0] with n hn
  exact isRegular_not_exceptional (hN0 n hn).1 hA8a.k_ge_two

/-! ## The model score -/

theorem wPrior_card_pos (k : ℕ) (S : Finset (Fin k)) : 0 < wPrior k S.card := by
  refine wPrior_pos k S.card ?_
  have h : S.card ≤ k := by simpa using Finset.card_le_univ S
  omega

/-- The unnormalised model score `w(|S|) D_S^{-1/2} (2b₀ + Q_S)^{-ν}` is positive (`n ≥ 1`). -/
theorem scoreW_pos {n k : ℕ} (hn : 1 ≤ n) (D : Data n k) (S : Finset (Fin k)) : 0 < scoreW D S := by
  have h1 := wPrior_card_pos k S
  have h2 : 0 < DS D S ^ (-(1 : ℝ) / 2) := Real.rpow_pos_of_pos (DS_pos D S) _
  have h3 : 0 < 2 * b0 + QS D S := by
    have := QS_nonneg hn D S
    have := b0_pos
    linarith
  have h4 : 0 < (2 * b0 + QS D S) ^ (-(nuPost n)) := Real.rpow_pos_of_pos h3 _
  unfold scoreW
  exact mul_pos (mul_pos h1 h2) h4

/-- `log` of the model score, split as in the display of l.301–303. -/
theorem log_scoreW {n k : ℕ} (hn : 1 ≤ n) (D : Data n k) (S : Finset (Fin k)) :
    Real.log (scoreW D S) = Real.log (wPrior k S.card) - (1 / 2 : ℝ) * Real.log (DS D S)
      - nuPost n * Real.log (2 * b0 + QS D S) := by
  have h1 := wPrior_card_pos k S
  have h2 : 0 < DS D S ^ (-(1 : ℝ) / 2) := Real.rpow_pos_of_pos (DS_pos D S) _
  have h3 : 0 < 2 * b0 + QS D S := by
    have := QS_nonneg hn D S
    have := b0_pos
    linarith
  have h4 : 0 < (2 * b0 + QS D S) ^ (-(nuPost n)) := Real.rpow_pos_of_pos h3 _
  unfold scoreW
  rw [Real.log_mul (mul_pos h1 h2).ne' h4.ne', Real.log_mul h1.ne' h2.ne',
    Real.log_rpow (DS_pos D S), Real.log_rpow h3]
  ring

/-! ## The deterministic bound of l.300–314 -/

/-- For a regular data set with `λ_min(G_𝒞) ≥ 1`, if `(2b₀ + Q_S)/(2b₀ + Q_𝒞) > m > 1` then
`Π(S ∣ Dₙ) ≤ exp(log c_k + (k/2) log(n+1) - (n/2) log m)`. -/
theorem postModel_le_exp {n k : ℕ} {D : Data n k} (hreg : IsRegular D) (hk : 2 ≤ k)
    (hl : 1 ≤ lambdaMin (gram D Finset.univ)) (S : Finset (Fin k)) {m : ℝ} (hm : 1 < m)
    (hr : m < (2 * b0 + QS D S) / (2 * b0 + QS D Finset.univ)) :
    postModel D S ≤ Real.exp (Real.log (Nat.choose (2 * k - 1) k : ℝ)
      + (k : ℝ) / 2 * Real.log ((n : ℝ) + 1) - (n : ℝ) / 2 * Real.log m) := by
  have hn4 : 4 ≤ n := le_trans (le_max_left _ _) hreg.1
  have hn1 : 1 ≤ n := by omega
  have hnR : (4 : ℝ) ≤ n := by exact_mod_cast hn4
  have hU := scoreW_pos hn1 D Finset.univ
  have hSp := scoreW_pos hn1 D S
  have h1 : postModel D S ≤ scoreW D S / scoreW D Finset.univ := by
    rw [(lemma_F1_o hreg hk).1 S]
    have hsum : scoreW D Finset.univ ≤ ∑ S' : Finset (Fin k), scoreW D S' :=
      Finset.single_le_sum (f := fun S' => scoreW D S') (fun S' _ => (scoreW_pos hn1 D S').le)
        (Finset.mem_univ _)
    exact div_le_div_of_nonneg_left hSp.le hU hsum
  refine h1.trans ?_
  refine (Real.log_le_iff_le_exp (div_pos hSp hU)).mp ?_
  rw [Real.log_div hSp.ne' hU.ne', log_scoreW hn1 D S, log_scoreW hn1 D Finset.univ]
  -- the first term: `w(|S|)/w(k) ≤ c_k`
  have hwS := wPrior_card_pos k S
  have hwU := wPrior_card_pos k (Finset.univ : Finset (Fin k))
  have hCpos : (0 : ℝ) < (Nat.choose (2 * k - 1) k : ℝ) := by
    exact_mod_cast Nat.choose_pos (by omega : k ≤ 2 * k - 1)
  have hA : Real.log (wPrior k S.card) - Real.log (wPrior k (Finset.univ : Finset (Fin k)).card)
      ≤ Real.log (Nat.choose (2 * k - 1) k : ℝ) := by
    rw [← Real.log_div hwS.ne' hwU.ne']
    exact Real.log_le_log (div_pos hwS hwU) ((lemma_F1_o hreg hk).2 S Finset.univ)
  -- the determinant terms
  have hiiS := lemma_F1_ii hreg hk hl S
  have hiiU := lemma_F1_ii hreg hk hl (Finset.univ : Finset (Fin k))
  have hlog0 : 0 ≤ Real.log (((n : ℝ) + 1) / 2) := by
    refine Real.log_nonneg ?_
    rw [le_div_iff₀ (by norm_num : (0 : ℝ) < 2)]
    linarith
  have hB : 0 ≤ Real.log (DS D S) :=
    le_trans (mul_nonneg (Nat.cast_nonneg _) hlog0) hiiS.1
  have hC : Real.log (DS D Finset.univ) ≤ (k : ℝ) * Real.log ((n : ℝ) + 1) := by
    have := hiiU.2
    simpa using this
  -- the exponent term
  have hXS : 0 < 2 * b0 + QS D S := by
    have := QS_nonneg hn1 D S
    have := b0_pos
    linarith
  have hXU : 0 < 2 * b0 + QS D Finset.univ := by
    have := QS_nonneg hn1 D Finset.univ
    have := b0_pos
    linarith
  have hm0 : 0 < m := by linarith
  have hD : Real.log m ≤ Real.log (2 * b0 + QS D S) - Real.log (2 * b0 + QS D Finset.univ) := by
    rw [← Real.log_div hXS.ne' hXU.ne']
    exact Real.log_le_log hm0 hr.le
  have hν : (n : ℝ) / 2 ≤ nuPost n := by
    unfold nuPost
    have := a0_pos
    linarith
  have hνnn : 0 ≤ nuPost n := le_trans (by positivity) hν
  have hc : 0 ≤ Real.log m := Real.log_nonneg hm.le
  have e1 : nuPost n * Real.log m ≤
      nuPost n * (Real.log (2 * b0 + QS D S) - Real.log (2 * b0 + QS D Finset.univ)) :=
    mul_le_mul_of_nonneg_left hD hνnn
  have e2 : (n : ℝ) / 2 * Real.log m ≤ nuPost n * Real.log m :=
    mul_le_mul_of_nonneg_right hν hc
  rw [mul_sub] at e1
  linarith

/-- `(k/2) log(n+1) ≤ (c/4)(n+1) + (k/2)(-1 - log(c/(2k)))` for `c > 0`, `k ≥ 1`. -/
theorem half_mul_log_succ_le {k : ℕ} (hk : 0 < k) {c : ℝ} (hc : 0 < c) (n : ℕ) :
    (k : ℝ) / 2 * Real.log ((n : ℝ) + 1)
      ≤ c / 4 * ((n : ℝ) + 1) + (k : ℝ) / 2 * (-1 - Real.log (c / (2 * k))) := by
  have hkR : (0 : ℝ) < k := by exact_mod_cast hk
  have ht : 0 < c / (2 * k) := by positivity
  have hn1 : (0 : ℝ) < (n : ℝ) + 1 := by positivity
  have h1 := Real.log_le_sub_one_of_pos (mul_pos ht hn1)
  rw [Real.log_mul ht.ne' hn1.ne'] at h1
  have h2 : Real.log ((n : ℝ) + 1) ≤ c / (2 * k) * ((n : ℝ) + 1) - 1 - Real.log (c / (2 * k)) := by
    linarith
  have h3 := mul_le_mul_of_nonneg_left h2 (by positivity : (0 : ℝ) ≤ (k : ℝ) / 2)
  have e : (k : ℝ) / 2 * (c / (2 * k) * ((n : ℝ) + 1)) = c / 4 * ((n : ℝ) + 1) := by
    field_simp
    ring
  calc (k : ℝ) / 2 * Real.log ((n : ℝ) + 1)
      ≤ (k : ℝ) / 2 * (c / (2 * k) * ((n : ℝ) + 1) - 1 - Real.log (c / (2 * k))) := h3
    _ = c / 4 * ((n : ℝ) + 1) + (k : ℝ) / 2 * (-1 - Real.log (c / (2 * k))) := by
        rw [← e]
        ring

/-! ## `Π(S ∣ Dₙ) → 0` for `S ⊉ S₀^𝒞` -/

/-- **Eq. `A3:ex`.** On `Ω₀`, for every `S ⊉ S₀^𝒞`: `Π(S ∣ Dₙ^𝒞) → 0`. -/
theorem tendsto_postModel_zero_of_not_superset {k : ℕ} {Ω : Type*} [MeasurableSpace Ω]
    (Q : Measure ((Fin k → ℝ) × ℝ)) (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ)
    (hA8a : FixedCandA8a k Q P Z) {ω : Ω} (hω : ω ∈ Omega0 Q P Z hA8a)
    (S : Finset (Fin k)) (hS : ¬ S0C Q ⊆ S) :
    Tendsto (fun n : ℕ => postModel (prefixData Z n ω) S) atTop (𝓝 0) := by
  have hQ := PopA8.of_A8a k Q P Z hA8a
  have hk := hA8a.k_ge_two
  have hk0 : 0 < k := by omega
  obtain ⟨N0, hN0⟩ := lemma_F2_a Q P Z hA8a hω
  have hτ := popVarY_pos Q hQ
  have hσC := sigma2C_pos Q hQ
  -- `(2b₀ + Q_T)/(n-1) → 1 - ρ_T²`
  have h2b : Tendsto (fun n : ℕ => 2 * b0 / ((n : ℝ) - 1)) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop tendsto_sub_one_atTop
  have hlim : ∀ T : Finset (Fin k), Tendsto
      (fun n : ℕ => (2 * b0 + QS (prefixData Z n ω) T) / ((n : ℝ) - 1)) atTop (𝓝 (1 - rho2S Q T)) := by
    intro T
    have h := h2b.add (lemma_F2_b Q P Z hA8a hω T).2.2
    rw [zero_add] at h
    exact h.congr fun n => (add_div _ _ _).symm
  have hu : 1 - rho2S Q Finset.univ = sigma2C Q / popVarY Q := by
    rw [one_sub_rho2S, (lemma_M0_c Q hQ Finset.univ (Finset.subset_univ _)).2.2.1]
  have ha : 1 - rho2S Q S = sigma2S Q S / popVarY Q := one_sub_rho2S Q S
  have hupos : 0 < sigma2C Q / popVarY Q := div_pos hσC hτ
  have hlt : sigma2C Q / popVarY Q < sigma2S Q S / popVarY Q :=
    div_lt_div_of_pos_right (lemma_M0_d Q hQ S hS) hτ
  -- the ratio `(2b₀ + Q_S)/(2b₀ + Q_𝒞) → σ_S²/σ_𝒞² > 1`
  have hratio : Tendsto (fun n : ℕ => (2 * b0 + QS (prefixData Z n ω) S) /
      (2 * b0 + QS (prefixData Z n ω) Finset.univ)) atTop
      (𝓝 ((1 - rho2S Q S) / (1 - rho2S Q Finset.univ))) := by
    have h := (hlim S).div (hlim Finset.univ) (by rw [hu]; exact hupos.ne')
    refine h.congr' ?_
    filter_upwards [eventually_ge_atTop 2] with n hn
    have hn2 : (2 : ℝ) ≤ n := by exact_mod_cast hn
    have hn1 : ((n : ℝ) - 1) ≠ 0 := by
      intro h0
      linarith
    exact div_div_div_cancel_right₀ hn1 _ _
  have hL : 1 < (1 - rho2S Q S) / (1 - rho2S Q Finset.univ) := by
    rw [ha, hu]
    exact (one_lt_div hupos).mpr hlt
  obtain ⟨m, hm1, hmL⟩ : ∃ m : ℝ, 1 < m ∧ m < (1 - rho2S Q S) / (1 - rho2S Q Finset.univ) :=
    ⟨(1 + (1 - rho2S Q S) / (1 - rho2S Q Finset.univ)) / 2, by linarith, by linarith⟩
  have hev : ∀ᶠ n : ℕ in atTop, m < (2 * b0 + QS (prefixData Z n ω) S) /
      (2 * b0 + QS (prefixData Z n ω) Finset.univ) :=
    hratio.eventually (lt_mem_nhds hmL)
  have hc : 0 < Real.log m := Real.log_pos hm1
  -- the exponential envelope
  set c := Real.log m with hcdef
  set K : ℝ := Real.log (Nat.choose (2 * k - 1) k : ℝ) + c / 4
    + (k : ℝ) / 2 * (-1 - Real.log (c / (2 * k))) with hK
  have hexp : Tendsto (fun n : ℕ => Real.exp (K - c / 4 * (n : ℝ))) atTop (𝓝 0) := by
    have h1 : Tendsto (fun n : ℕ => c / 4 * (n : ℝ)) atTop atTop :=
      tendsto_natCast_atTop_atTop.const_mul_atTop (by positivity)
    have h2 : Tendsto (fun n : ℕ => -(c / 4 * (n : ℝ))) atTop atBot := tendsto_neg_atTop_atBot.comp h1
    have h3 : Tendsto (fun n : ℕ => K + -(c / 4 * (n : ℝ))) atTop atBot :=
      tendsto_atBot_add_const_left atTop K h2
    exact Real.tendsto_exp_atBot.comp (h3.congr fun n => (sub_eq_add_neg _ _).symm)
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hexp ?_ ?_
  · filter_upwards [eventually_ge_atTop N0] with n hn
    obtain ⟨hreg, -⟩ := hN0 n hn
    have hn1 : 1 ≤ n := by
      have := le_trans (le_max_left 4 (2 * k)) hreg.1
      omega
    exact (postProb_mem_Icc hn1 (prefixData Z n ω) _).1
  · filter_upwards [eventually_ge_atTop N0, hev] with n hn hr
    obtain ⟨hreg, -, -, -, hl, -⟩ := hN0 n hn
    refine (postModel_le_exp hreg hk hl S hm1 hr).trans (Real.exp_le_exp.mpr ?_)
    have hB := half_mul_log_succ_le hk0 hc n
    rw [hK]
    linarith

/-! ## From models to events -/

/-- `Π(B ∣ D) = ∑_{S ∈ B} Π(S ∣ D)` for a model event `B` when `Ω = 2^{[k]}`. -/
theorem postProb_model_eq_sum {n k : ℕ} (hn : 1 ≤ n) (D : Data n k)
    (hΩ : Omega D = (Finset.univ : Finset (Finset (Fin k)))) (B : Finset (Fin k) → Prop)
    [DecidablePred B] :
    postProb D (fun S _ _ => B S) = ∑ S ∈ (Finset.univ : Finset (Finset (Fin k))).filter B, postModel D S := by
  classical
  obtain ⟨hpos, hlt⟩ := postNum_univ_pos_lt_top hn D
  have hmem : ∀ S : Finset (Fin k), S ∈ Omega D := fun S => by
    rw [hΩ]
    exact Finset.mem_univ S
  have hnum : ∀ S : Finset (Fin k), postNum D (fun S' _ _ => S' = S)
      = ENNReal.ofReal (modelPrior D S * mS D S) :=
    fun S => postNum_model_eq hn D S (hmem S)
  have hB : postNum D (fun S _ _ => B S)
      = ∑ S ∈ (Finset.univ : Finset (Finset (Fin k))).filter B, ENNReal.ofReal (modelPrior D S * mS D S) := by
    rw [TS.postNum_model hn D B, hΩ, Finset.sum_filter]
    refine Finset.sum_congr rfl fun S _ => ?_
    by_cases h : B S <;> simp [h]
  have hterm : ∀ S : Finset (Fin k), postModel D S
      = (ENNReal.ofReal (modelPrior D S * mS D S) / postNum D (fun _ _ _ => True)).toReal := by
    intro S
    unfold postModel postProb
    rw [hnum S]
  have hfin : ∀ S : Finset (Fin k),
      ENNReal.ofReal (modelPrior D S * mS D S) / postNum D (fun _ _ _ => True) ≠ ⊤ := by
    intro S
    rw [div_eq_mul_inv]
    exact ENNReal.mul_ne_top ENNReal.ofReal_ne_top (ENNReal.inv_ne_top.mpr hpos.ne')
  unfold postProb
  rw [hB, Finset.sum_congr rfl (fun S _ => hterm S), ← ENNReal.toReal_sum (fun S _ => hfin S)]
  congr 1
  simp only [div_eq_mul_inv, Finset.sum_mul]

/-- `Π(Θ ∣ D) = 1`. -/
theorem postProb_univ_eq_one {n k : ℕ} (hn : 1 ≤ n) (D : Data n k) :
    postProb D (fun _ _ _ => True) = 1 := by
  obtain ⟨hpos, hlt⟩ := postNum_univ_pos_lt_top hn D
  unfold postProb
  rw [ENNReal.div_self hpos.ne' hlt.ne]
  simp

/-! ## Theorem `thm:mis`(ii) -/

/-- **Theorem `thm:mis`(ii) (inclusion).** On `Ω₀`: `Π(S ⊇ S₀^𝒞 ∣ Dₙ^𝒞) → 1`. -/
theorem thm_mis_partII {k : ℕ} {Ω : Type*} [MeasurableSpace Ω]
    (Q : Measure ((Fin k → ℝ) × ℝ)) (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ)
    (hA8a : FixedCandA8a k Q P Z) {ω : Ω} (hω : ω ∈ Omega0 Q P Z hA8a) :
    Tendsto (fun n : ℕ => postProb (prefixData Z n ω) (fun S _ _ => S0C Q ⊆ S)) atTop (𝓝 1) := by
  classical
  obtain ⟨N0, hN0⟩ := lemma_F2_a Q P Z hA8a hω
  have hsum : Tendsto (fun n : ℕ => ∑ S ∈ (Finset.univ : Finset (Finset (Fin k))).filter
      (fun S => ¬ S0C Q ⊆ S), postModel (prefixData Z n ω) S) atTop (𝓝 0) := by
    have h := tendsto_finsetSum
      ((Finset.univ : Finset (Finset (Fin k))).filter (fun S => ¬ S0C Q ⊆ S))
      (fun S hS => tendsto_postModel_zero_of_not_superset Q P Z hA8a hω S (Finset.mem_filter.mp hS).2)
    simpa using h
  have h1 := (tendsto_const_nhds (x := (1 : ℝ))).sub hsum
  rw [sub_zero] at h1
  refine h1.congr' ?_
  filter_upwards [eventually_ge_atTop N0] with n hn
  obtain ⟨hreg, -⟩ := hN0 n hn
  have hn1 : 1 ≤ n := by
    have := le_trans (le_max_left 4 (2 * k)) hreg.1
    omega
  have hΩ : Omega (prefixData Z n ω) = (Finset.univ : Finset (Finset (Fin k))) := by
    rw [isRegular_Omega hreg, Finset.powerset_univ]
  have e1 := postProb_model_eq_sum hn1 (prefixData Z n ω) hΩ (fun S => S0C Q ⊆ S)
  have e2 : ∑ S ∈ (Finset.univ : Finset (Finset (Fin k))).filter (fun _ => True),
      postModel (prefixData Z n ω) S = 1 := by
    rw [← postProb_model_eq_sum hn1 (prefixData Z n ω) hΩ (fun _ => True)]
    exact postProb_univ_eq_one hn1 _
  have e3 := Finset.sum_filter_add_sum_filter_not (Finset.univ : Finset (Finset (Fin k)))
    (fun S => S0C Q ⊆ S) (fun S => postModel (prefixData Z n ω) S)
  simp only [Finset.filter_True] at e2
  show 1 - _ = _
  linarith

end SmcBvs.ThmM
